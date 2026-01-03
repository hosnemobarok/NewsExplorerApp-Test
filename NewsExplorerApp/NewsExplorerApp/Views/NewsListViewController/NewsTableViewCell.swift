//
//  NewsTableViewCell.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import Foundation
import UIKit

class NewsTableViewCell: UITableViewCell {
    
    static let identifier = "NewsTableViewCell"
    
    private let articleImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 10
        iv.backgroundColor = .secondarySystemBackground
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()
    
    private let titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 17, weight: .semibold)
        lbl.numberOfLines = 2
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    private let descriptionLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 14)
        lbl.textColor = .secondaryLabel
        lbl.numberOfLines = 2
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    private let contentPreviewLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 13)
        lbl.textColor = .tertiaryLabel
        lbl.numberOfLines = 3
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    private let dateLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 12)
        lbl.textColor = .tertiaryLabel
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()
    
    // MARK: - Init
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(articleImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(contentPreviewLabel)
        contentView.addSubview(dateLabel)
        self.setupConstraints()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    // MARK: - Configure Cell
    func configure(with article: Article) {
        self.titleLabel.text = article.title
        self.descriptionLabel.text = article.description ?? ""
        self.contentPreviewLabel.text = article.content ?? ""
        self.dateLabel.text = article.publishedAt
        
        // Show shimmer while loading
        let placeholder = UIImage(systemName: "newspaper")
        self.articleImageView.loadImage(from: article.urlToImage, placeholder: placeholder)
    }
    
    // MARK: - Constraints
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            self.articleImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            self.articleImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            self.articleImageView.widthAnchor.constraint(equalToConstant: 100),
            self.articleImageView.heightAnchor.constraint(equalToConstant: 100),
            self.articleImageView.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12),
            
            self.titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            self.titleLabel.leadingAnchor.constraint(equalTo: articleImageView.trailingAnchor, constant: 12),
            self.titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            self.descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            self.descriptionLabel.leadingAnchor.constraint(equalTo: articleImageView.trailingAnchor, constant: 12),
            self.descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            self.dateLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 4),
            self.dateLabel.leadingAnchor.constraint(equalTo: articleImageView.trailingAnchor, constant: 12),
            self.dateLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            
            self.contentPreviewLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 4),
            self.contentPreviewLabel.leadingAnchor.constraint(equalTo: articleImageView.trailingAnchor, constant: 12),
            self.contentPreviewLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            self.contentPreviewLabel.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    // MARK: - Prepare For Reuse
    override func prepareForReuse() {
        super.prepareForReuse()
        articleImageView.image = nil
        titleLabel.text = nil
        descriptionLabel.text = nil
        contentPreviewLabel.text = nil
        dateLabel.text = nil
    }
}
