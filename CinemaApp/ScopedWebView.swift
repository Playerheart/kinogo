import SwiftUI
import WebKit

struct ScopedWebView: UIViewRepresentable {
    let url: URL
    @Binding var isLoading: Bool
    var onMovieTap: ((URL) -> Void)? = nil

    private static let blockRulesJSON: String = "[{\"trigger\":{\"url-filter\":\".*\",\"if-domain\":[\"*b5c1d2e8c9982e3b965a27ac72ru7284cc.com\"]},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*\",\"if-domain\":[\"*agl010.pro\"]},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*\",\"if-domain\":[\"*cvt-s1.agl010.pro\"]},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*\",\"if-domain\":[\"*agl007.site\"]},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*\",\"if-domain\":[\"*agl008.shop\"]},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*\",\"if-domain\":[\"*krasnomaga.link\"]},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*\",\"if-domain\":[\"*temptcdn.com\"]},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*pinco.*\"},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*kysh.*\"},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*promocode.*\"},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*bahis.*\"},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*kazanmak.*\"},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*googlesyndication.*\"},\"action\":{\"type\":\"block\"}},{\"trigger\":{\"url-filter\":\".*doubleclick.*\"},\"action\":{\"type\":\"block\"}}]"

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        if #available(iOS 10.0, *) {
            config.mediaTypesRequiringUserActionForPlayback = []
        }
        config.preferences.javaScriptCanOpenWindowsAutomatically = false

        WKContentRuleListStore.default().compileContentRuleList(
            forIdentifier: "ScopedBlock_v29",
            encodedContentRuleList: ScopedWebView.blockRulesJSON
        ) { list, _ in
            if let list = list { config.userContentController.add(list) }
        }

        let js = """
        (function(){
        var HIDE_ID='__scoped_hide__';

        function ensureStyle(){
        if(document.getElementById(HIDE_ID))return;
        if(!document.head)return;
        var s=document.createElement('style');
        s.id=HIDE_ID;
        s.innerHTML=
        '.app-download,.app-download.full-b,.video-block-strip,'+
        '.shareUs,.sectionComments,.seoTip,.mylist,.dwnl,'+
        '.footerWrap,'+
        '#eruda,.__chobitsu-hide__,'+
        'a.moved-tg,.moved,.moved2,.yellow-banner,.luxury-banner,.usermark__panel,'+
        '.rocketme_brand_block,.rocketme_brand_block_brand,.rocketme_brand_site_container,.rocketme_brand_image,'+
        'a[href*="kinogo.luxury"],a[href*="luxury"],'+
        'iframe[id^="adangle-"],iframe[id^="br5g"],iframe[id^="eas-"],iframe[src*="agl010"],iframe[src*="cvt-s1"],iframe[src*="agl007"],iframe[src*="agl008"],iframe[src*="krasnomaga"],'+
        '[id^="adangle-"],[id^="br5g"],[id^="eas-"],.ad-branding,ins.ad-branding,ins[data-key],'+
        'img[src*="pinco"],img[src*="kysh"],img[src*="promocode"],img[src*="agl010"],img[src*="agl007"],img[src*="agl008"],img[src*="b5c1d2e8"],'+
        '[data-key="4ed59b8f-48b5-417a-9e88-3fb2deccafd1"],[data-adblock-hidden="1"]{display:none !important;}'+
        '.sliderWrap{margin:8px !important;box-sizing:border-box !important;}'+
        '.catBlock{margin:8px !important;box-sizing:border-box !important;border-radius:10px !important;overflow:visible !important;}'+
        '.js-nav-group.is-open > .js-nav-content{display:block !important;}'+
        '.js-xs-group.is-open > .xsort__options{display:block !important;}';
        document.head.appendChild(s);
        }

        function hideByImage(){
        var imgs=document.querySelectorAll('img');
        for(var i=0;i<imgs.length;i++){
        var img=imgs[i];
        if(img.getAttribute('data-adblock-hidden'))continue;
        var src=(img.src||img.getAttribute('data-src')||'').toLowerCase();
        var isAd=src.indexOf('pinco')!==-1||src.indexOf('kysh')!==-1||src.indexOf('promocode')!==-1||src.indexOf('bahis')!==-1||src.indexOf('b5c1d2e8')!==-1||src.indexOf('agl010')!==-1||src.indexOf('agl007')!==-1||src.indexOf('agl008')!==-1;
        if(!isAd)continue;
        img.style.setProperty('display','none','important');
        img.setAttribute('data-adblock-hidden','1');
        }
        }

        function fixFilterButtons(){
        var btns=document.querySelectorAll('button:not([type])');
        for(var b=0;b<btns.length;b++){
            if(btns[b].closest('.search-box') || btns[b].closest('.header__search') || btns[b].getAttribute('data-action')) continue;
            btns[b].setAttribute('type','button');
        }
        var filterBtns=document.querySelectorAll('.js-xs-showsort, .js-xf-filter-toggle, .js-xs-sort, .js-xf-reset, .js-xf-close, .js-xf-close-null, .js-xf-clear');
        for(var f=0;f<filterBtns.length;f++){
            filterBtns[f].setAttribute('type','button');
        }
        }

        function installMenuFallback(){
        if(window.__menuFallbackInstalled)return;
        window.__menuFallbackInstalled=true;

        document.addEventListener('submit',function(e){
            if(e.target && (e.target.closest('.xsort') || e.target.closest('.js-xf-groups') || e.target.closest('.xfilter-popup'))){
                e.preventDefault();
                e.stopPropagation();
            }
        },true);

        document.addEventListener('click',function(e){
            var t=e.target;
            if(!t||!t.closest)return;

            // Если клик по кнопке фильтра или внутри попапа фильтра — не мешаем родному JS сайта
            if(t.closest('.js-xf-filter-toggle') || t.closest('.js-xf-filter') || t.closest('.xfilter-popup') || t.closest('.js-xf-reset')){
                return;
            }

            // Разделы: Фильмы, По году, По странам, Сериалы, Дорамы
            var navBtn=t.closest('.js-nav-button');
            if(navBtn){
                var grp=navBtn.closest('.js-nav-group');
                if(grp){
                    e.preventDefault();
                    e.stopPropagation();
                    var wasOpen=grp.classList.contains('is-open');
                    var all=document.querySelectorAll('.js-nav-group.is-open');
                    for(var i=0;i<all.length;i++)all[i].classList.remove('is-open');
                    if(!wasOpen)grp.classList.add('is-open');
                }
                return;
            }

            // Кнопка открытия списка сортировки
            var sortBtn=t.closest('.js-xs-showsort');
            if(sortBtn){
                var sgrp=sortBtn.closest('.js-xs-group');
                if(sgrp){
                    e.preventDefault();
                    e.stopPropagation();
                    e.stopImmediatePropagation();
                    sgrp.classList.toggle('is-open');
                }
                return;
            }

            // Выбор пункта сортировки — закрываем меню, но даём родному JS сработать
            if(t.closest('.js-xs-sort')){
                var openSort=document.querySelectorAll('.js-xs-group.is-open');
                for(var s=0;s<openSort.length;s++)openSort[s].classList.remove('is-open');
                return;
            }

            // Закрываем открытые списки при клике вне них
            if(!t.closest('.js-nav-group')){
                var allNav=document.querySelectorAll('.js-nav-group.is-open');
                for(var j=0;j<allNav.length;j++)allNav[j].classList.remove('is-open');
            }
            if(!t.closest('.js-xs-group')){
                var allSort=document.querySelectorAll('.js-xs-group.is-open');
                for(var k=0;k<allSort.length;k++)allSort[k].classList.remove('is-open');
            }
        },true);
        }

        function run(){
        try{ensureStyle();}catch(e){}
        try{hideByImage();}catch(e){}
        try{fixFilterButtons();}catch(e){}
        try{installMenuFallback();}catch(e){}
        }

        if(document.readyState==='loading'){
        document.addEventListener('DOMContentLoaded',run);
        }else{
        run();
        }
        [50,150,400,800,1500,3000,6000,10000].forEach(function(d){setTimeout(run,d);});
        })();
        """

        let script = WKUserScript(source: js, injectionTime: .atDocumentEnd, forMainFrameOnly: false)
        config.userContentController.addUserScript(script)

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.allowsBackForwardNavigationGestures = true
        webView.customUserAgent = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.backgroundColor = .black

        context.coordinator.webView = webView
        context.coordinator.onMovieTap = onMovieTap
        context.coordinator.initialURL = url
        context.coordinator.lastLoadedURL = url
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        if context.coordinator.lastLoadedURL != url {
            context.coordinator.lastLoadedURL = url
            context.coordinator.initialURL = url
            context.coordinator.retryCount = 0
            context.coordinator.hasLoadedOnce = false
            uiView.load(URLRequest(url: url))
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator(isLoading: $isLoading) }

    class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate {
        weak var webView: WKWebView?
        let isLoading: Binding<Bool>
        var onMovieTap: ((URL) -> Void)?
        var lastLoadedURL: URL?
        var initialURL: URL?
        var retryCount = 0
        var hasLoadedOnce = false
        private let maxRetries = 4

        init(isLoading: Binding<Bool>) { self.isLoading = isLoading }

        private func isMovieURL(_ url: URL) -> Bool {
            let s = url.absoluteString
            if s.range(of: #"/page/\d+/"#, options: .regularExpression) != nil { return false }
            if s.contains("do=search") { return false }
            if s.contains("xfsearch") || s.contains("dle_sort") { return false }
            let pattern = AppConfig.profile.movieURLRegex
            return s.range(of: pattern, options: [.regularExpression, .caseInsensitive]) != nil
        }

        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            guard let url = navigationAction.request.url else { decisionHandler(.allow); return }
            if navigationAction.navigationType == .linkActivated, isMovieURL(url) {
                onMovieTap?(url)
                decisionHandler(.cancel)
                return
            }
            decisionHandler(.allow)
        }

        func webView(_ webView: WKWebView,
                     createWebViewWith configuration: WKWebViewConfiguration,
                     for navigationAction: WKNavigationAction,
                     windowFeatures: WKWindowFeatures) -> WKWebView? {
            if navigationAction.targetFrame == nil, let url = navigationAction.request.url {
                if isMovieURL(url) { onMovieTap?(url) }
                else { webView.load(navigationAction.request) }
            }
            return nil
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            if !hasLoadedOnce {
                DispatchQueue.main.async { self.isLoading.wrappedValue = true }
            }
        }
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            retryCount = 0
            hasLoadedOnce = true
            DispatchQueue.main.async { self.isLoading.wrappedValue = false }
        }
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            DispatchQueue.main.async { self.isLoading.wrappedValue = false }
        }
        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            DispatchQueue.main.async { self.isLoading.wrappedValue = false }
            guard !hasLoadedOnce, let u = initialURL, retryCount < maxRetries else { return }
            retryCount += 1
            let delay = Double(retryCount) * 1.5
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                webView.load(URLRequest(url: u))
            }
        }
    }
}
