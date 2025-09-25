//
//  HomeRouter.swift
//  Orangicos
//
//  Created by Rayane Xavier on 25/09/25.
//

import Foundation
import SwiftUI

protocol HomeRouterProtocol {
    associatedtype Destination: View
    func navigateToDetalhe(presenter: HomePresenter) -> Destination
}

class HomeRouter: HomeRouterProtocol {
    
    func navigateToDetalhe(presenter: HomePresenter) -> some View {
        return DetailView(presenter: presenter)
    }
}
