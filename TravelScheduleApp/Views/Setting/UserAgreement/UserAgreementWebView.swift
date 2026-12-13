//
//  UserAgreementWebView.swift
//  TravelScheduleApp
//
//  Created by Данил on 12/12/2026.
//

import SwiftUI
import WebKit

struct UserAgreementWebView: UIViewRepresentable {
  let url: URL
  
  func makeUIView(context: Context) -> WKWebView {
    let webView = WKWebView()
    webView.allowsBackForwardNavigationGestures = true
    return webView
  }
  
  func updateUIView(_ webView: WKWebView, context: Context) {
    if webView.url != url {
      let request = URLRequest(url: url)
      webView.load(request)
    }
  }
}
