package He_thong_quan_ly.demo.Config;

import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;

import He_thong_quan_ly.demo.Service.Kho.KhoMasterDataService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Component
@RequiredArgsConstructor
@Slf4j
public class CacheWarmupConfig {

    private final KhoMasterDataService khoMasterDataService;

    @EventListener(ApplicationReadyEvent.class)
    public void warmupKhoMasterDataCache() {
        try {
            khoMasterDataService.getMasterData();
            log.info("Kho master-data cache warmed up successfully");
        } catch (Exception ex) {
            log.warn("Unable to warm up kho master-data cache at startup: {}", ex.getMessage());
        }
    }
}
