//
//  DetailView.swift
//  Orangicos
//
//  Created by Rayane Xavier on 25/09/25.
//

import SwiftUI

protocol DetailViewProtocol: AnyObject {
    func displayTarefas(_ produtos: [Produto])
}

struct DetailView: View {
    
    @StateObject var presenter: HomePresenter
    
    var body: some View {
        List(presenter.produtos) { produto in
            Text(produto.titulo)
        }
        .onAppear {
            presenter.viewDidLoad()
        }
    }
}
