//
//  ColorPickerView.swift
//  SpinWheelApp
//
//  Created by Yiğit Bal on 01.01.2025.
//

import UIKit
import SnapKit

protocol ColorPickerViewDelegate: AnyObject {
    func colorPickerDidSelectColor(_ color: UIColor)
}

class ColorPickerView: UIView {
    
    weak var delegate: ColorPickerViewDelegate?
    
    private let colors: [UIColor] = [
        .systemRed, .systemOrange, .systemYellow, .systemGreen,
        .systemBlue, .systemIndigo, .systemPurple, .systemPink,
        .systemTeal, .systemCyan, .systemBrown, .systemMint,
        .systemGray, .systemGray2, .systemGray3, .systemGray4,
        .systemGray5, .systemGray6
    ]
    
    private var colorButtons: [UIButton] = []
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Select Color"
        label.font = .systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .center
        return label
    }()
    
    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.distribution = .fillEqually
        stack.spacing = 12
        return stack
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .systemBackground
        
        addSubview(titleLabel)
        addSubview(stackView)
        
        setupConstraints()
        setupColorButtons()
    }
    
    private func setupConstraints() {
        titleLabel.snp.makeConstraints {
            $0.top.equalToSuperview().offset(20)
            $0.left.right.equalToSuperview().inset(20)
        }
        
        stackView.snp.makeConstraints {
            $0.top.equalTo(titleLabel.snp.bottom).offset(20)
            $0.left.right.equalToSuperview().inset(20)
            $0.bottom.equalToSuperview().offset(-20)
        }
    }
    
    private func setupColorButtons() {
        var currentRow: UIStackView?
        
        for (index, color) in colors.enumerated() {
            if index % 6 == 0 {
                currentRow = UIStackView()
                currentRow?.axis = .horizontal
                currentRow?.distribution = .fillEqually
                currentRow?.spacing = 12
                stackView.addArrangedSubview(currentRow!)
            }
            
            let button = createColorButton(color: color)
            colorButtons.append(button)
            currentRow?.addArrangedSubview(button)
        }
    }
    
    private func createColorButton(color: UIColor) -> UIButton {
        let button = UIButton(type: .custom)
        button.backgroundColor = color
        button.layer.cornerRadius = 20
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.systemGray4.cgColor
        button.addTarget(self, action: #selector(colorButtonTapped(_:)), for: .touchUpInside)
        
        button.snp.makeConstraints {
            $0.width.height.equalTo(40)
        }
        
        return button
    }
    
    @objc private func colorButtonTapped(_ sender: UIButton) {
        // Update selection visual
        colorButtons.forEach { button in
            button.layer.borderColor = UIColor.systemGray4.cgColor
            button.layer.borderWidth = 2
            button.transform = .identity
        }
        
        sender.layer.borderColor = UIColor.systemBlue.cgColor
        sender.layer.borderWidth = 3
        UIView.animate(withDuration: 0.2) {
            sender.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }
        
        delegate?.colorPickerDidSelectColor(sender.backgroundColor ?? .systemBlue)
    }
}

