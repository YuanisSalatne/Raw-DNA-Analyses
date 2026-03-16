import 'package:universal_html/js.dart' as js;

import '../config/ad_config.dart';

class AdService {
  static void showBannerAd(String divId, String adSlot, {String format = 'auto'}) {
    try {
      js.context.callMethod('showAdBanner', [divId, adSlot, format]);
    } catch (_) {
      // Ad script not loaded
    }
  }

  static void showTopBanner(String divId) {
    showBannerAd(divId, AdConfig.topBannerSlot);
  }

  static void showBottomBanner(String divId) {
    showBannerAd(divId, AdConfig.bottomBannerSlot);
  }

  static void showInlineAd(String divId) {
    showBannerAd(divId, AdConfig.inlineAdSlot, format: 'rectangle');
  }

  static void showSidebarAd(String divId) {
    showBannerAd(divId, AdConfig.sidebarAdSlot, format: 'vertical');
  }

  static void showLoadingAd(String divId) {
    showBannerAd(divId, AdConfig.loadingAdSlot, format: 'rectangle');
  }

  static void showMidContentAd(String divId) {
    showBannerAd(divId, AdConfig.midContentAdSlot, format: 'auto');
  }

  static void trackAnalysisEvent(String eventName, Map<String, dynamic> params) {
    try {
      js.context.callMethod('trackEvent', [eventName, js.JsObject.jsify(params)]);
    } catch (_) {}
  }

  static void trackAdImpression(String placement) {
    trackAnalysisEvent('ad_impression', {'placement': placement});
  }
}
