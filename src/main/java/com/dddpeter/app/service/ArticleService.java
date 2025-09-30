package com.dddpeter.app.service;

import com.dddpeter.app.entity.Article;
import com.dddpeter.app.entity.Article.ArticleStatus;
import com.dddpeter.app.mapper.ArticleMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class ArticleService {
    
    @Autowired
    private ArticleMapper articleMapper;
    
    public List<Article> getAllArticles() {
        return articleMapper.selectList(null);
    }
    
    public Optional<Article> getArticleById(Long id) {
        return Optional.ofNullable(articleMapper.selectById(id));
    }
    
    public List<Article> getArticlesByAuthor(Long authorId) {
        return articleMapper.findByAuthorId(authorId);
    }
    
    public List<Article> getArticlesByStatus(ArticleStatus status) {
        return articleMapper.findByStatus(status);
    }
    
    public List<Article> getPublishedArticles() {
        return articleMapper.findPublishedArticlesOrderByCreatedAtDesc(ArticleStatus.PUBLISHED);
    }
    
    public Article createArticle(Article article) {
        articleMapper.insert(article);
        return article;
    }
    
    public Article updateArticle(Long id, Article articleDetails) {
        Article article = articleMapper.selectById(id);
        if (article == null) {
            throw new RuntimeException("文章不存在，ID: " + id);
        }
        
        article.setTitle(articleDetails.getTitle());
        article.setContent(articleDetails.getContent());
        article.setStatus(articleDetails.getStatus());
        
        articleMapper.updateById(article);
        return article;
    }
    
    public Article publishArticle(Long id) {
        Article article = articleMapper.selectById(id);
        if (article == null) {
            throw new RuntimeException("文章不存在，ID: " + id);
        }
        
        article.setStatus(ArticleStatus.PUBLISHED);
        articleMapper.updateById(article);
        return article;
    }
    
    public Article archiveArticle(Long id) {
        Article article = articleMapper.selectById(id);
        if (article == null) {
            throw new RuntimeException("文章不存在，ID: " + id);
        }
        
        article.setStatus(ArticleStatus.ARCHIVED);
        articleMapper.updateById(article);
        return article;
    }
    
    public void deleteArticle(Long id) {
        Article article = articleMapper.selectById(id);
        if (article == null) {
            throw new RuntimeException("文章不存在，ID: " + id);
        }
        articleMapper.deleteById(id);
    }
    
    public List<Article> searchArticles(String keyword) {
        return articleMapper.findByTitleOrContentContaining(keyword);
    }
    
    public long getArticleCountByAuthor(Long authorId) {
        return articleMapper.countByAuthorId(authorId);
    }
    
    public long getTotalArticleCount() {
        return articleMapper.selectCount(null);
    }
}
