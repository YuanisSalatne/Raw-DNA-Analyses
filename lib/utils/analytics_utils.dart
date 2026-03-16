import 'package:universal_html/js.dart' as js;

class AnalyticsUtils {
  static void trackEvent(String eventName, [Map<String, dynamic>? params]) {
    try {
      final jsParams = params != null
          ? js.JsObject.jsify(params)
          : js.JsObject.jsify({});
      js.context.callMethod('trackEvent', [eventName, jsParams]);
    } catch (_) {
      // Analytics not available (dev mode or blocked)
    }
  }

  static void trackFileUpload(String format, int snpCount) {
    trackEvent('file_upload', {
      'format': format,
      'snp_count': snpCount,
    });
  }

  static void trackAnalysisComplete(int markersFound, int elevated, int moderate) {
    trackEvent('analysis_complete', {
      'markers_found': markersFound,
      'elevated_count': elevated,
      'moderate_count': moderate,
    });
  }

  static void trackSnpDetailView(String rsid, String category) {
    trackEvent('snp_detail_view', {
      'rsid': rsid,
      'category': category,
    });
  }

  static void trackAffiliateClick(String placement, String url) {
    trackEvent('affiliate_click', {
      'placement': placement,
      'url': url,
    });
  }

  static void trackAdImpression(String placement) {
    trackEvent('ad_impression', {
      'placement': placement,
    });
  }

  static void trackShare(String method) {
    trackEvent('share_report', {
      'method': method,
    });
  }
}
