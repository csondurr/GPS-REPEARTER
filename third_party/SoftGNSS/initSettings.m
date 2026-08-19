function settings = initSettings()
% =========================================================================
%  ADANA SIMULASYONU KONFIGURASYON DOSYASI VE TERIM ACIKLAMALARI
%  Proje: SoftGNSS Yazilimsal Alici Tasarimi
% =========================================================================

%% 1. Islem Ayarlari (Processing Settings) ================================

% msToProcess: Veri isleme suresi (milisaniye).
% Neden 90000? Bir GPS uydusunun tum navigasyon mesajini (Ephemeris) 
% indirmesi 30 saniye surer. Konumun tam oturmasi (Convergence) icin
% guvenli bir aralik olan 90 saniye secildi.
settings.msToProcess        = 90000;        

% numberOfChannels: Alicinin ayni anda takip edebilecegi uydu kanali sayisi.
% 8 kanal, gokyuzunde ayni anda gorulebilen ortalama uydu sayisi icin yeterlidir.
settings.numberOfChannels   = 8;            

% skipNumberOfSamples: Veri dosyasinin basindan atlanacak ornek sayisi.
% Neden 0? Veriyi ortadan baslatmak (skipping), uydu mesajlarinin baslangic
% bitlerini (Preamble) kacirmamiza ve 'Index Error' hatasi almamiza neden oldu.
% 0 yaparak senkronizasyonu en bastan sagladik.
settings.skipNumberOfSamples = 0;    
settings.skipNumberOfBytes   = 0;

%% 2. Sinyal Dosya Ayarlari (Signal Settings) =============================
settings.fileName           = 'adana_sim_long.bin'; 

% fileType: Dosya icerik tipi.
% 2 = I/Q Verisi (In-Phase & Quadrature). Sinyalin hem genlik hem de 
% faz bilgisini tasiyan karmasik (complex) sayi formatidir.
settings.fileType           = 2;            

% dataType: Veri saklama formati.
% 'schar' = Signed Char. Veriler 8-bitlik (-128 ile +127 arasi) tamsayilar 
% halinde saklanmistir.
settings.dataType           = 'schar';      

%% 3. Frekans Ayarlari (Frequencies) ======================================

% samplingFreq: Ornekleme Frekansi.
% Analog sinyalin dijitale cevrilirken saniyede kac kez olculdugunu gosterir.
% Nyquist teoremine gore sinyal bant genisliginin en az 2 kati olmalidir.
% Burada 2.5 MHz kullanilmistir.
settings.samplingFreq       = 2500000;      

% IF (Intermediate Frequency): Ara Frekans.
% Uydu sinyali donanim tarafindan dusurulen frekanstir.
% 0 olmasi, sinyalin Baseband (Taban Bant) seviyesine indirildigini gosterir.
settings.IF                 = 0;            

% codeFreqBasis: PRN Kod Frekansi (Chipping Rate).
% GPS L1 sinyali saniyede 1.023 Milyon cip (bit benzeri atma) gonderir.
settings.codeFreqBasis      = 1.023e6;      

% codeLength: Bir PRN kod dizisinin uzunlugu (1023 cip).
settings.codeLength         = 1023;

%% 4. Yakalama Ayarlari (Acquisition) =====================================
% Acquisition: Uydularin varligini ve yaklasik frekansini bulma surecidir.

settings.skipAcquisition    = 0;            % Yakalamayi atlama, hepsini tara.
settings.acqSatelliteList   = 1:32;         % PRN 1-32 arasindaki tum GPS uydularini ara.

% acqSearchBand: Doppler Kaymasi Arama Araligi (+/- 14 kHz).
% Uydularin hareketi nedeniyle frekans kayar (Doppler Etkisi). 
% Alici, merkez frekansin 14 kHz altina ve ustune bakarak uydyu arar.
settings.acqSearchBand      = 14;           

% acqThreshold: Sinyal Yakalama Esigi.
% Bir sinyalin "var" sayilmasi icin gurultuden ne kadar yuksek olmasi gerektigi.
% Bunu 4.5'e dusurerek zayif sinyalli uydulari da yakaladik ve kanal sayisini doldurduk.
settings.acqThreshold       = 4.5;          

settings.acquisition.cohCodePeriods = 1;    
settings.acquisition.nonCohSums     = 1;

%% 5. Takip Dongusu (Tracking Loops) ======================================
% Tracking: Yakalanan sinyale kilitlenip (Lock) surekli izleme islemidir.

settings.enableFastTracking      = 0;

% DLL (Delay Locked Loop): Kod Takip Dongusu.
% Uydudan gelen 1023 ciplik kod ile alicinin urettigi kodun zamanlamasini hizalar.
settings.dllDampingRatio         = 0.7;     
settings.dllNoiseBandwidth       = 1;       % Dar bant genisligi gurultuyu azaltir.
settings.dllCorrelatorSpacing    = 0.5;     % Erken (Early) ve Gec (Late) korelatorler arasi mesafe.

% PLL (Phase Locked Loop): Faz Kilitmeli Dongu.
% Tasiyici dalganin fazini takip eder. Navigasyon bitlerini (0/1) buradan okuruz.
settings.pllDampingRatio         = 0.7;
settings.pllNoiseBandwidth       = 25;      % Islemci yuku ve hassasiyet dengesi.

% FLL (Frequency Locked Loop): Frekans Kilitmeli Dongu.
% Buyuk frekans degisimlerini (yuksek Doppler) takip etmek icin kullanilir.
settings.fllDampingRatio         = 0.7;
settings.fllNoiseBandwidth       = 10;      

%% 6. Navigasyon Cozumu (Navigation Solution) =============================
% PVT (Position, Velocity, Time) hesabinin yapildigi kisim.

settings.navSolRate         = 1;            % Saniyede 1 kez konum hesapla (1 Hz).
settings.navSolPeriod       = 1000;         % Hesaplama periyodu (ms).

% elevationMask: Yukseklik Maskesi (Derece).
% Ufuk cizgisinden 10 derece asagidaki uydulari dikkate alma.
% Cunku bu uydularin sinyalleri atmosferden gecerken cok bozulur.
settings.elevationMask      = 10;           

settings.useTropCorr        = 0;            % Troposferik hata duzeltmesi kapali.
settings.truePosition.E     = nan;          % Referans konum bilinmiyor (bos).
settings.truePosition.N     = nan;
settings.truePosition.U     = nan;

%% 7. Cizim ve Gorsellestirme (Plotting) ==================================
settings.plotTracking       = 1;            % Takip grafiklerini ciz (Acik).
settings.plotAcq            = 1;            % Yakalama grafiklerini ciz (Acik).

%% 8. Sabitler (Constants) ================================================
settings.c                  = 299792458;    % Isik hizi (metre/saniye).
settings.startOffset        = 68.802;       % Sinyal baslangic zaman ofseti (ms).

%% 9. Sinyal Kalitesi (C/No - Carrier to Noise Density) ===================
% Sinyal gucunun gurultuye oranini gosterir. GPS sinyal kalitesinin ana gostergesidir.
settings.CNo.accTime        = 0.001;
settings.CNo.enableVSM      = 0;
settings.CNo.VSMinterval    = 400;
settings.CNo.PRM_K          = 200;
settings.CNo.PRM_M          = 20;
settings.CNo.MOMinterval    = 200;
settings.CNo.Plot           = 1;            % C/No grafigini aktif et.
settings.VLLen              = 0;

end