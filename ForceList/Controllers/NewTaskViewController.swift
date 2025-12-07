//
//  NewTaskViewController.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit

class NewTaskViewController: UIViewController, NewTaskModalViewDelegate {
    
    
    lazy var modalView: NewTaskModalView = {
        let width = view.frame.width - CGFloat(30)
        let height = CGFloat(470)
        let frame = CGRect(x: 15, y: view.center.y - (height / 2), width: width, height: height)
        let modal = NewTaskModalView(frame: frame, task: task)
        modal.delegate = self
        return modal
    }()
    
    private var task: Task?
    
    init(task: Task? = nil) {
        super.init(nibName: nil, bundle: nil)
        
        modalTransitionStyle = .crossDissolve
        
        modalPresentationStyle = .overFullScreen
        
        self.task = task
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .black.withAlphaComponent(0.9)
        
        modalView.transform = CGAffineTransform(scaleX: 0, y: 0)
        
        view.addSubview(modalView)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        UIView.animate(withDuration: 0.50, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 3, options: [.curveEaseOut]) {
            self.modalView.transform = CGAffineTransform.identity
        }
    }
    
    func didCloseModal() {
        
        dismiss(animated: true)
        
    }

}
