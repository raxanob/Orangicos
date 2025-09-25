//
//  HomeBuilder.swift
//  Orangicos
//
//  Created by Rayane Xavier on 25/09/25.
//

import SwiftUI

struct HomeModuleBuilder {
    static func build() -> some View {
        let router = HomeRouter()
        let presenter = HomePresenter(router: router)
        let interactor = HomeInteractor(presenter: presenter)
        presenter.interactor = interactor

        return HomeView(presenter: presenter)
    }
}
