//
//  ViewController.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit
import RealmSwift

class ViewController: UIViewController {

    @IBOutlet weak var titleView: UIView!
    
    @IBOutlet weak var tableVIew: UITableView!
    
    var tasks: [Task] = []
    
    let realm = try! Realm()
    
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
        
        tableVIew.tableFooterView = UIView()
        
        tableVIew.separatorStyle = .none
        
        tableVIew.rowHeight = UITableView.automaticDimension
        
        view.addSubview(addButton)
        
        NotificationCenter.default.addObserver(self, selector: #selector(addToTasks), name: Notification.Name("com.serhii.createTask"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(updateTask), name: Notification.Name("com.serhii.updateTask"), object: nil)
        
    }
    
    @objc func updateTask(_ notification: Notification) {
        
        if let userInfo = notification.userInfo,
        
        let taskToUpdate = userInfo["UpdateTask"] as? Task
        
        {
            let taskIndex = tasks.firstIndex { task in
                task.id == taskToUpdate.id
            }
            
            guard let taskIndex = taskIndex else {return}
            
            tasks[taskIndex] = taskToUpdate
            
            tableVIew.reloadData()
        }
        
    }
    
    /// Add a task to tasks array
    @objc func addToTasks(_ notification: Notification) {
        
        if let userInfo = notification.userInfo,
        
        let task = userInfo["Task"] as? Task
        
        {
            // Create a local task data to add to local data storage (Realm)
            let localTask = LocalTask()
            localTask._id = task.id
            localTask.text = task.text
            localTask.category = task.category
            localTask.createdDate = task.date
            localTask.isComplete = task.isComplete
            
            addToRealm(data: localTask)
            
            tasks.append(task)
            tableVIew.reloadData()
        }
        
    }
    
    
    func addToRealm(data: LocalTask) {
        do {
            try realm.write {
                realm.add(data)
            }
        } catch let error as NSError {
            let textError = error.localizedDescription
            os_log("\(textError)", type: .error)
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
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
    
    
    @IBAction func settingsTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "goToSettings", sender: nil)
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
        
        let task = tasks[indexPath.row]
        
        cell.configure(with: task, delegate: self)
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        
        if editingStyle == .delete {
            
            tasks.remove(at: indexPath.row)
            
            tableView.deleteRows(at: [indexPath], with: .automatic)
            
        }
        
    }
}

extension ViewController: TaskTableViewCellDelegate {
    
    func willUpdateTask(with task: Task) {
        
        let newTaskViewController = NewTaskViewController(task: task)
            
        present(newTaskViewController, animated: true)
        
    }
    
    func willCheckTask(with id: String, isComplete: Bool) {
        
        let taskIndex = tasks.firstIndex { task in
            
            id == task.id
            
        }
        
        if let taskIndex = taskIndex {
            
            tasks[taskIndex].isComplete = isComplete
            
        }
        
        tableVIew.reloadData()
        
    }
    
    
}
