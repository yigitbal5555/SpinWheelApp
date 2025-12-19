//
//  SpinWheelViewController.swift
//  SpinWheelApp
//
//  Created by Yiğit Bal on 01.01.2025.
//

import UIKit
import SnapKit

class SpinWheelViewController: UIViewController {
    
    private var segments: [SpinWheelSegment] = [
        SpinWheelSegment(name: "Option 1", color: .systemRed),
        SpinWheelSegment(name: "Option 2", color: .systemBlue),
        SpinWheelSegment(name: "Option 3", color: .systemGreen),
        SpinWheelSegment(name: "Option 4", color: .systemYellow)
    ]
    
    private var selectedSegmentIndex: Int?
    private var selectedColor: UIColor?
    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = true
        return scrollView
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        return view
    }()
    
    private let spinWheelView: SpinWheelView = {
        let view = SpinWheelView()
        return view
    }()
    
    private let spinButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("SPIN", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 24, weight: .bold)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 30
        button.layer.shadowColor = UIColor.systemBlue.cgColor
        button.layer.shadowOpacity = 0.3
        button.layer.shadowOffset = CGSize(width: 0, height: 4)
        button.layer.shadowRadius = 8
        return button
    }()
    
    private let resultLabel: UILabel = {
        let label = UILabel()
        label.text = "Tap SPIN to start!"
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.textAlignment = .center
        label.textColor = .systemBlue
        label.numberOfLines = 0
        return label
    }()
    
    private let editButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Edit Segments", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .medium)
        button.backgroundColor = .systemGray5
        button.setTitleColor(.label, for: .normal)
        button.layer.cornerRadius = 12
        return button
    }()
    
    private let segmentsTableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = .systemBackground
        tableView.layer.cornerRadius = 12
        tableView.separatorStyle = .singleLine
        tableView.isHidden = true
        return tableView
    }()
    
    private let colorPickerView: ColorPickerView = {
        let view = ColorPickerView()
        view.isHidden = true
        return view
    }()
    
    private let nameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter segment name"
        textField.borderStyle = .roundedRect
        textField.font = .systemFont(ofSize: 16)
        textField.isHidden = true
        return textField
    }()
    
    private let saveSegmentButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Save", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        button.backgroundColor = .systemGreen
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 8
        button.isHidden = true
        return button
    }()
    
    private let addSegmentButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+ Add Segment", for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 12
        button.isHidden = true
        return button
    }()
    
    private var isEditingMode = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        setupActions()
        updateWheel()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        title = "Spin Chooser"
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(spinWheelView)
        contentView.addSubview(spinButton)
        contentView.addSubview(resultLabel)
        contentView.addSubview(editButton)
        contentView.addSubview(segmentsTableView)
        contentView.addSubview(colorPickerView)
        contentView.addSubview(nameTextField)
        contentView.addSubview(saveSegmentButton)
        contentView.addSubview(addSegmentButton)
        
        segmentsTableView.delegate = self
        segmentsTableView.dataSource = self
        segmentsTableView.register(UITableViewCell.self, forCellReuseIdentifier: "SegmentCell")
        
        spinWheelView.delegate = self
        colorPickerView.delegate = self
    }
    
    private func setupConstraints() {
        scrollView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
        
        contentView.snp.makeConstraints {
            $0.edges.equalToSuperview()
            $0.width.equalToSuperview()
        }
        
        spinWheelView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(40)
            $0.centerX.equalToSuperview()
            $0.width.height.equalTo(300)
        }
        
        resultLabel.snp.makeConstraints {
            $0.top.equalTo(spinWheelView.snp.bottom).offset(30)
            $0.left.right.equalToSuperview().inset(20)
        }
        
        spinButton.snp.makeConstraints {
            $0.top.equalTo(resultLabel.snp.bottom).offset(30)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(200)
            $0.height.equalTo(60)
        }
        
        editButton.snp.makeConstraints {
            $0.top.equalTo(spinButton.snp.bottom).offset(20)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(200)
            $0.height.equalTo(44)
        }
        
        segmentsTableView.snp.makeConstraints {
            $0.top.equalTo(editButton.snp.bottom).offset(20)
            $0.left.right.equalToSuperview().inset(20)
            $0.height.equalTo(300)
        }
        
        nameTextField.snp.makeConstraints {
            $0.top.equalTo(segmentsTableView.snp.bottom).offset(20)
            $0.left.right.equalToSuperview().inset(20)
            $0.height.equalTo(44)
        }
        
        colorPickerView.snp.makeConstraints {
            $0.top.equalTo(nameTextField.snp.bottom).offset(20)
            $0.left.right.equalToSuperview().inset(20)
            $0.height.equalTo(200)
        }
        
        saveSegmentButton.snp.makeConstraints {
            $0.top.equalTo(colorPickerView.snp.bottom).offset(20)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(150)
            $0.height.equalTo(44)
        }
        
        addSegmentButton.snp.makeConstraints {
            $0.top.equalTo(saveSegmentButton.snp.bottom).offset(20)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(200)
            $0.height.equalTo(44)
        }
        
        contentView.snp.makeConstraints {
            $0.bottom.equalTo(addSegmentButton.snp.bottom).offset(40)
        }
    }
    
    private func setupActions() {
        spinButton.addTarget(self, action: #selector(spinButtonTapped), for: .touchUpInside)
        editButton.addTarget(self, action: #selector(editButtonTapped), for: .touchUpInside)
        saveSegmentButton.addTarget(self, action: #selector(saveSegmentButtonTapped), for: .touchUpInside)
        addSegmentButton.addTarget(self, action: #selector(addSegmentButtonTapped), for: .touchUpInside)
    }
    
    @objc private func spinButtonTapped() {
        guard !segments.isEmpty else {
            resultLabel.text = "Please add at least one segment!"
            return
        }
        
        spinWheelView.spin()
        resultLabel.text = "Spinning..."
    }
    
    @objc private func editButtonTapped() {
        isEditingMode.toggle()
        updateEditingUI()
    }
    
    @objc private func saveSegmentButtonTapped() {
        guard let index = selectedSegmentIndex,
              index >= 0 && index < segments.count else { return }
        
        let name = nameTextField.text?.trimmingCharacters(in: .whitespaces) ?? ""
        let color = selectedColor ?? segments[index].color
        
        segments[index].name = name.isEmpty ? "Segment \(index + 1)" : name
        segments[index].color = color
        
        updateWheel()
        segmentsTableView.reloadData()
        
        // Reset selection
        selectedSegmentIndex = nil
        selectedColor = nil
        nameTextField.text = ""
        nameTextField.isHidden = true
        colorPickerView.isHidden = true
        saveSegmentButton.isHidden = true
    }
    
    @objc private func addSegmentButtonTapped() {
        let newSegment = SpinWheelSegment(
            name: "Segment \(segments.count + 1)",
            color: [.systemRed, .systemBlue, .systemGreen, .systemYellow, .systemPurple, .systemOrange].randomElement() ?? .systemBlue
        )
        segments.append(newSegment)
        updateWheel()
        segmentsTableView.reloadData()
    }
    
    private func updateEditingUI() {
        UIView.animate(withDuration: 0.3) {
            self.segmentsTableView.isHidden = !self.isEditingMode
            self.addSegmentButton.isHidden = !self.isEditingMode
            
            if !self.isEditingMode {
                self.nameTextField.isHidden = true
                self.colorPickerView.isHidden = true
                self.saveSegmentButton.isHidden = true
                self.selectedSegmentIndex = nil
            }
        }
        
        editButton.setTitle(isEditingMode ? "Done Editing" : "Edit Segments", for: .normal)
    }
    
    private func updateWheel() {
        spinWheelView.setSegments(segments)
    }
}

// MARK: - SpinWheelViewDelegate
extension SpinWheelViewController: SpinWheelViewDelegate {
    func spinWheelDidSelectSegment(_ segment: SpinWheelSegment, at index: Int) {
        resultLabel.text = "Selected: \(segment.name)"
        
        UIView.animate(withDuration: 0.3, animations: {
            self.resultLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.3) {
                self.resultLabel.transform = .identity
            }
        }
    }
}

// MARK: - ColorPickerViewDelegate
extension SpinWheelViewController: ColorPickerViewDelegate {
    func colorPickerDidSelectColor(_ color: UIColor) {
        selectedColor = color
    }
}

// MARK: - UITableViewDataSource & UITableViewDelegate
extension SpinWheelViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return segments.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SegmentCell", for: indexPath)
        let segment = segments[indexPath.row]
        
        cell.textLabel?.text = segment.name.isEmpty ? "Segment \(indexPath.row + 1)" : segment.name
        cell.backgroundColor = segment.color.withAlphaComponent(0.3)
        cell.textLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        
        let colorView = UIView(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        colorView.backgroundColor = segment.color
        colorView.layer.cornerRadius = 15
        cell.accessoryView = colorView
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        selectedSegmentIndex = indexPath.row
        let segment = segments[indexPath.row]
        
        nameTextField.text = segment.name
        selectedColor = segment.color
        nameTextField.isHidden = false
        colorPickerView.isHidden = false
        saveSegmentButton.isHidden = false
        
        // Scroll to editing area
        DispatchQueue.main.async {
            self.scrollView.scrollRectToVisible(self.nameTextField.frame, animated: true)
        }
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            guard segments.count > 1 else {
                let alert = UIAlertController(title: "Cannot Delete", message: "You must have at least one segment.", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
                return
            }
            
            segments.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
            updateWheel()
        }
    }
    
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
}

