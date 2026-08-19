%% GPS SİNYAL ARAMA (ACQUISITION) MODÜLÜ
% Bu kod, ham IQ verisini tarar, tüm uyduları (1-32) ve 
% tüm Doppler frekanslarını deneyerek mevcut uyduları bulur.

clear; clc; close all;

%% 1. AYARLAR
dosya_yolu = 'C:\Users\barba\Desktop\GPS_REPEARTER\kayit.wav'; 
fs = 2.048e6;           % Örnekleme frekansı (SDR ayarınız)
ms_to_process = 1;      % Analiz için kaç ms veri kullanılacak (Genelde 1ms yeterlidir)
search_range = 5000;    % Doppler arama aralığı (+/- 5000 Hz)
step_size = 500;        % Doppler arama adımı (500 Hz)
threshold = 10.0;        % Eşik değeri (Tepe noktası / Ortalama gürültü oranı)

% G1 ve G2 Tap Noktaları (PRN 1'den 32'ye kadar)
% Her uydunun kimliği farklıdır.
sat_taps = [
    2,6; 3,7; 4,8; 5,9; 1,9; 2,10; 1,8; 2,9; 3,10; 2,3;
    3,4; 5,6; 6,7; 7,8; 8,9; 9,10; 1,4; 2,5; 3,6; 4,7;
    5,8; 6,9; 7,10; 4,5; 5,6; 6,7; 7,8; 8,9; 9,10; 1,4;
    2,5; 3,6];

%% 2. VERİ YÜKLEME
fprintf('Dosya okunuyor: %s\n', dosya_yolu);
try
    % Sadece gerekli kadar (1ms + biraz fazlası) oku
    num_samples = round(fs * (ms_to_process / 1000));
    [raw_data, ~] = audioread(dosya_yolu, [1, num_samples]);
    
    % I ve Q kanallarını birleştir (Karmaşık Sayı)
    data = complex(raw_data(:,1), raw_data(:,2))';
    
    % DC Offset temizleme ve Normalizasyon
    data = data - mean(data);
    data = data / std(data);
    
    fprintf('Veri yüklendi. Arama başlıyor (Bu işlem biraz sürebilir)...\n');
    fprintf('------------------------------------------------------------\n');
    fprintf('| PRN | DURUM   | DOPPLER (Hz) | KOD FAZI | MAX GÜÇ (Ratio)|\n');
    fprintf('------------------------------------------------------------\n');
    
catch
    error('Dosya bulunamadı veya okunamadı!');
end

%% 3. ARAMA DÖNGÜSÜ (Tüm PRN'ler için)
samples_per_ms = round(fs / 1000);
ts = 1/fs;
tc = 1/1.023e6;
n = 0:samples_per_ms-1;

% Sonuçları saklamak için
detected_sats = []; 

for prn = 1:32
    % --- A) CA KODU ÜRETİMİ (O anki PRN için) ---
    % 1023 bitlik Gold Code üret
    g1 = ones(1,10); g2 = ones(1,10);
    ca_code = zeros(1,1023);
    tap1 = sat_taps(prn, 1);
    tap2 = sat_taps(prn, 2);
    
    for i = 1:1023
        out1 = g1(10);
        out2 = bitxor(g2(tap1), g2(tap2));
        ca_code(i) = bitxor(out1, out2);
        g1 = [bitxor(g1(3),g1(10)) g1(1:9)];
        g2 = [bitxor(bitxor(bitxor(bitxor(bitxor(g2(2),g2(3)),g2(6)),g2(8)),g2(9)),g2(10)) g2(1:9)];
    end
    ca_code = 2*ca_code - 1; % 0/1 -> -1/+1 dönüşümü
    
    % Kodu örnekleme frekansına uydur (Resampling)
    code_idx = ceil((0:samples_per_ms-1) * 1.023e6 / fs) + 1;
    code_idx(code_idx > 1023) = 1023;
    sampled_code = ca_code(code_idx);
    
    % Kodun FFT'sini al (Hız için döngü dışında)
    fft_code = conj(fft(sampled_code));
    
    % --- B) DOPPLER ARAMASI ---
    max_peak_val = 0;
    best_doppler = 0;
    best_phase = 0;
    
    % Frekans aralığını tara (-5000 Hz ile +5000 Hz arası)
    freq_bins = -search_range : step_size : search_range;
    
    for freq = freq_bins
        % 1. Carrier Wipe-off (Doppler'i sil)
        % Sinyali ters yönde döndürerek Baseband'e indir
        carrier = exp(-1i * 2 * pi * freq * n * ts);
        baseband_sig = data(1:samples_per_ms) .* carrier;
        
        % 2. FFT Korelasyonu
        fft_sig = fft(baseband_sig);
        res = abs(ifft(fft_sig .* fft_code)).^2;
        
        % 3. Tepe Değeri Kontrolü
        [peak_val, peak_idx] = max(res);
        
        if peak_val > max_peak_val
            max_peak_val = peak_val;
            best_doppler = freq;
            best_phase = peak_idx;
            avg_noise = mean(res); % Kabaca gürültü seviyesi
        end
    end
    
    % --- C) KARAR VERME ---
    % Eğer bulunan en yüksek tepe, ortalama gürültüden belirgin şekilde yüksekse (Ratio)
    peak_ratio = max_peak_val / avg_noise;
    
    if peak_ratio > threshold
        fprintf('| %02d  | BULUNDU | %5d Hz     | %5d    | %0.2f           |\n', ...
            prn, best_doppler, best_phase, peak_ratio);
        detected_sats = [detected_sats; prn, best_doppler, best_phase, peak_ratio];
        
        % Bulunan uydunun grafiğini çiz (Opsiyonel - İlk 4 uyduyu çiz)
        if size(detected_sats, 1) <= 4
            figure;
            % Tekrar hesapla grafiği çizmek için
            carrier = exp(-1i * 2 * pi * best_doppler * n * ts);
            bb = data(1:samples_per_ms) .* carrier;
            correlation = abs(ifft(fft(bb) .* fft_code)).^2;
            plot(correlation);
            title(['PRN ' num2str(prn) ' - Doppler: ' num2str(best_doppler) 'Hz']);
            xlabel('Kod Fazı (Örnek)'); ylabel('Korelasyon Gücü'); grid on;
        end
    else
        % Konsolu kirletmemek için bulunamayanları yazdırmıyoruz
        % fprintf('| %02d  | ...     | ...          | ...      | ...             |\n', prn);
    end
end

fprintf('------------------------------------------------------------\n');
fprintf('Arama tamamlandı. Toplam %d uydu bulundu.\n', size(detected_sats, 1));