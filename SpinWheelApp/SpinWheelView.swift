//
//  SpinWheelView.swift
//  SpinWheelApp
//
//  Created by Yiğit Bal on 01.01.2025.
//

import UIKit
import SnapKit

protocol SpinWheelViewDelegate: AnyObject {
    func spinWheelDidSelectSegment(_ segment: SpinWheelSegment, at index: Int)
}

class SpinWheelView: UIView {
    
    weak var delegate: SpinWheelViewDelegate?
    
    private var segments: [SpinWheelSegment] = []
    private var wheelLayer: CAShapeLayer?
    private var isSpinning = false
    
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    private let centerCircle: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 20
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.2
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = 4
        return view
    }()
    
    private let pointerView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        return view
    }()
    
    private let pointerTriangle: CAShapeLayer = {
        let layer = CAShapeLayer()
        layer.fillColor = UIColor.systemRed.cgColor
        layer.strokeColor = UIColor.white.cgColor
        layer.lineWidth = 2
        return layer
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
        backgroundColor = .clear
        
        addSubview(containerView)
        addSubview(pointerView)
        containerView.addSubview(centerCircle)
        
        pointerView.layer.addSublayer(pointerTriangle)
        
        setupConstraints()
        setupPointer()
    }
    
    private func setupConstraints() {
        containerView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
        
        centerCircle.snp.makeConstraints {
            $0.center.equalToSuperview()
            $0.width.height.equalTo(40)
        }
        
        pointerView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(-10)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(30)
            $0.height.equalTo(40)
        }
    }
    
    private func setupPointer() {
        let path = UIBezierPath()
        path.move(to: CGPoint(x: 15, y: 0))
        path.addLine(to: CGPoint(x: 0, y: 30))
        path.addLine(to: CGPoint(x: 30, y: 30))
        path.close()
        pointerTriangle.path = path.cgPath
    }
    
    func setSegments(_ segments: [SpinWheelSegment]) {
        self.segments = segments
        drawWheel()
    }
    
    func addSegment(_ segment: SpinWheelSegment) {
        segments.append(segment)
        drawWheel()
    }
    
    func updateSegment(at index: Int, segment: SpinWheelSegment) {
        guard index >= 0 && index < segments.count else { return }
        segments[index] = segment
        drawWheel()
    }
    
    func removeSegment(at index: Int) {
        guard index >= 0 && index < segments.count else { return }
        segments.remove(at: index)
        drawWheel()
    }
    
    private func drawWheel() {
        wheelLayer?.removeFromSuperlayer()
        
        guard !segments.isEmpty else { return }
        
        let wheelLayer = CAShapeLayer()
        let center = CGPoint(x: bounds.width / 2, y: bounds.height / 2)
        let radius = min(bounds.width, bounds.height) / 2 - 10
        let anglePerSegment = 2 * .pi / CGFloat(segments.count)
        
        for (index, segment) in segments.enumerated() {
            let startAngle = CGFloat(index) * anglePerSegment - .pi / 2
            let endAngle = CGFloat(index + 1) * anglePerSegment - .pi / 2
            
            let path = UIBezierPath()
            path.move(to: center)
            path.addArc(withCenter: center, radius: radius, startAngle: startAngle, endAngle: endAngle, clockwise: false)
            path.close()
            
            let segmentLayer = CAShapeLayer()
            segmentLayer.path = path.cgPath
            segmentLayer.fillColor = segment.color.cgColor
            segmentLayer.strokeColor = UIColor.white.cgColor
            segmentLayer.lineWidth = 2
            
            wheelLayer.addSublayer(segmentLayer)
            
            // Add text label
            let labelAngle = startAngle + anglePerSegment / 2
            let labelRadius = radius * 0.7
            let labelX = center.x + cos(labelAngle) * labelRadius
            let labelY = center.y + sin(labelAngle) * labelRadius
            
            let textLayer = CATextLayer()
            textLayer.string = segment.name.isEmpty ? "Segment \(index + 1)" : segment.name
            textLayer.fontSize = 16
            textLayer.foregroundColor = UIColor.white.cgColor
            textLayer.alignmentMode = .center
            textLayer.frame = CGRect(x: labelX - 50, y: labelY - 10, width: 100, height: 20)
            textLayer.contentsScale = UIScreen.main.scale
            
            wheelLayer.addSublayer(textLayer)
        }
        
        containerView.layer.addSublayer(wheelLayer)
        self.wheelLayer = wheelLayer
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        drawWheel()
    }
    
    func spin() {
        guard !segments.isEmpty && !isSpinning else { return }
        
        isSpinning = true
        
        // Randomly select a segment
        let selectedIndex = Int.random(in: 0..<segments.count)
        
        // Calculate the angle for the selected segment
        let anglePerSegment = 360.0 / CGFloat(segments.count)
        let segmentCenterAngle = CGFloat(selectedIndex) * anglePerSegment + anglePerSegment / 2
        
        // Add multiple full rotations (3-6 rotations) plus the angle to reach the selected segment
        // The pointer is at the top (270 degrees or -90 degrees), so we need to account for that
        let baseRotations = CGFloat.random(in: 1080...2160) // 3-6 full rotations
        let targetAngle = baseRotations + (360 - segmentCenterAngle + 90)
        
        let rotation = CABasicAnimation(keyPath: "transform.rotation")
        rotation.fromValue = 0
        rotation.toValue = targetAngle * .pi / 180
        rotation.duration = 3.0
        rotation.timingFunction = CAMediaTimingFunction(name: .easeOut)
        rotation.fillMode = .forwards
        rotation.isRemovedOnCompletion = false
        
        CATransaction.begin()
        CATransaction.setCompletionBlock { [weak self] in
            guard let self = self else { return }
            self.isSpinning = false
            
            // Apply the final transform
            let finalTransform = CGAffineTransform(rotationAngle: targetAngle * .pi / 180)
            self.containerView.transform = finalTransform
            
            self.delegate?.spinWheelDidSelectSegment(self.segments[selectedIndex], at: selectedIndex)
        }
        
        containerView.layer.add(rotation, forKey: "spin")
        CATransaction.commit()
    }
    
    func resetRotation() {
        containerView.layer.removeAnimation(forKey: "spin")
        containerView.transform = .identity
        isSpinning = false
    }
}

