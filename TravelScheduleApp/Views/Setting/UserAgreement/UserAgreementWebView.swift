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
  let onError: (ErrorState) -> Void
  
  func makeCoordinator() -> Coordinator {
    Coordinator(onError: onError)
  }
  
  func makeUIView(context: Context) -> WKWebView {
    let webView = WKWebView()
    webView.navigationDelegate = context.coordinator
    webView.allowsBackForwardNavigationGestures = true
    webView.load(URLRequest(url: url))
    
    return webView
  }
  
  func updateUIView(_ webView: WKWebView, context: Context) {}
}

final class Coordinator: NSObject, WKNavigationDelegate {
  
  private let onError: (ErrorState) -> Void
  
  init(onError: @escaping (ErrorState) -> Void) {
    self.onError = onError
  }
  
  func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
    handleError(error)
  }
  
  func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
    handleError(error)
  }
  
  private func handleError(_ error: Error) {
    let error = error as NSError
    
    if error.domain == NSURLErrorDomain {
      switch error.code {
        case NSURLErrorCancelled:
          return
          
        case NSURLErrorNotConnectedToInternet,
        NSURLErrorNetworkConnectionLost:
          onError(.internetError)
          
        default:
          onError(.serverError)
      }
    } else {
      onError(.serverError)
    }
  }
}
