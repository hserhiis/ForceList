//
//  NewTaskViewController.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit

class NewTaskViewController: UIViewController, NewTaskModalViewDelegate {
    
    var taskManager = TaskManager()
    
    lazy var modalView: NewTaskModalView = {
        let width = view.frame.width - CGFloat(30)
        let height = CGFloat(470)
        let frame = CGRect(x: 15, y: view.center.y - (height / 2), width: width, height: height)
        let modal = NewTaskModalView(frame: frame)
        modal.delegate = self
        return modal
    }()
    
    init() {
        super.init(nibName: nil, bundle: nil)
        
        modalTransitionStyle = .crossDissolve
        
        modalPresentationStyle = .overFullScreen
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .black.withAlphaComponent(0.9)
        
        view.addSubview(modalView)
    }
    
    func didCloseModal() {
        
        dismiss(animated: true)
        
    }
    
    func didSubmitModal(with data: ModalData) {
         
        taskManager.setText(with: data.text)
        taskManager.setCategory(with: data.category)
        
        taskManager.addTask()
        
        dismiss(animated: true)
        
    }

}
