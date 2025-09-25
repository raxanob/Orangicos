//
//  HomeInteractor.swift
//  Orangicos
//
//  Created by Rayane Xavier on 25/09/25.
//

import Foundation

protocol HomeInteractorProtocol {
    func fetchTarefas()
}

final class HomeInteractor: HomeInteractorProtocol {
    var presenter: HomePresenter
    
    init(presenter: HomePresenter) {
        self.presenter = presenter
    }
    
    func fetchTarefas() {
        // Simula uma chamada de rede
        let mockTarefas = [
            Produto(id: UUID(), titulo: "Comprar pão"),
            Produto(id: UUID(), titulo: "Estudar VIPER")
        ]
        presenter.tarefasFetched(mockTarefas)
    }
}
