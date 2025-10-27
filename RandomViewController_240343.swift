import UIKit

class MyViewController: UIViewController {
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Additional setup before the view appears
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "My View Controller"
        
        // Add any additional UI elements here
        setupNavigationBar()
    }
    
    private func setupNavigationBar() {
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    // MARK: - Actions
    @objc private func handleAction() {
        // Handle button taps or other actions
        print("Action triggered in MyViewController")
    }
    
    // MARK: - Helper Methods
    private func configureConstraints() {
        // Configure Auto Layout constraints here
    }
}