//
//  ViewController.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var titleView: UIView!
    
    @IBOutlet weak var tableVIew: UITableView!
    
    var taskManager = TaskManager()
    
    var tasks: [ModalData] = []
    
    lazy var addButton: UIButton = {
        let button = UIButton()
        
        button.backgroundColor = .link
        
        button.tintColor = .white
        
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        
        button.imageView?.layer.transform = CATransform3DMakeScale(1.4, 1.4, 1.4)
        
        button.addTarget(self, action: #selector(addTaskButtonTapped), for: .touchUpInside)
        
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        titleView.clipsToBounds = true
        
        titleView.layer.cornerRadius = 24
        
        titleView.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
        
        tableVIew.dataSource = self
        
        tableVIew.estimatedRowHeight = 80
        
        tableVIew.rowHeight = UITableView.automaticDimension
        
        view.addSubview(addButton)
        
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        let safeAreaBottom = view.safeAreaInsets.bottom
        let height: CGFloat = 60
        let width: CGFloat = 60
        let xPos: CGFloat = view.frame.width / 2 - width / 2
        let yPos: CGFloat = view.frame.height - height - safeAreaBottom
        
        addButton.frame = CGRect(x: xPos, y: yPos, width: width, height: height)
        
        addButton.layer.cornerRadius = width / 2
        
    }
    
    @objc func addTaskButtonTapped() {
        let newTaskViewController = NewTaskViewController()
        
        present(newTaskViewController, animated: true)
    }

}

extension ViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return tasks.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: TaskTableViewCell.identifier,
            for: indexPath
        ) as? TaskTableViewCell else {
            return UITableViewCell()
        }
        
)
        
        cell.configure(with: task.task) // самый правильный способ
        
        return cell
    }
}
