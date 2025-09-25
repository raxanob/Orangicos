//
//  HomeView.swift
//  Orangicos
//
//  Created by Rayane Xavier on 04/09/25.
//

import SwiftUI

protocol HomeViewProtocol: AnyObject {
    func displayTarefas(_ produtos: [Produto])
}

struct HomeView: View {
    
    @ObservedObject var presenter: HomePresenter
    
    var body: some View {
        List(presenter.produtos) { produto in
            Text(produto.titulo)
        }
        .onAppear {
            presenter.viewDidLoad()
        }
    }
}
