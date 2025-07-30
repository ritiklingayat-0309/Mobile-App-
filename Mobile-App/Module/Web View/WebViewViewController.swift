//
//  WebViewViewController.swift
//  Mobile-App
//
//  Created by Ritik Lingayat on 24/07/25.
//

import UIKit
import WebKit

class WebViewViewController: UIViewController {
    var objPageType: PageType = .AboutUs
    @IBOutlet weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()
        webView.navigationDelegate = self
        if objPageType == .AboutUs {
            self.title = "About Us"

            if let url = URL(string: "https://www.flipkartcareers.com/#!/aboutus") {
                let request = URLRequest(url: url)
                webView.load(request)
            }
        } else if objPageType == .PrivacyPolicy {
            self.title = "Privacy Policy"
            if let url = URL(string: "https://www.flipkart.com/pages/privacypolicy") {
                let request = URLRequest(url: url)
                webView.load(request)
            }
        } else if objPageType == .TermsAndConditions {
            self.title = "Terms and Conditions"
            if let url = URL(string: "https://affiliate.flipkart.com/terms-of-use") {
                let request = URLRequest(url: url)
                webView.load(request)
            }
        }
    }
}

extension WebViewViewController : WKNavigationDelegate {
    // Called when navigation starts
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        activityIndicator.startAnimating()
        activityIndicator.isHidden = false
    }
    // Called when navigation finishes
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        activityIndicator.stopAnimating()
        activityIndicator.isHidden = true
    }
    // Called when navigation fails
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        activityIndicator.stopAnimating()
        activityIndicator.isHidden = true
    }
}


