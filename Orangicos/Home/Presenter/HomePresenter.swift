//
//  HomePresenter.swift
//  Orangicos
//
//  Created by Rayane Xavier on 25/09/25.
//

import Foundation

final class HomePresenter: ObservableObject {
    
    @Published var produtos: [Produto] = []
    
    var interactor: HomeInteractorProtocol?
    var router: any HomeRouterProtocol
    
    init(router: any HomeRouterProtocol) {
        self.router = router
    }
    
    func viewDidLoad() {
        interactor?.fetchTarefas()
    }
    
    func tarefasFetched(_ produtos: [Produto]) {
        self.produtos = produtos
    }
}
