package com.dddpeter.app.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dddpeter.app.entity.Article;
import com.dddpeter.app.entity.Article.ArticleStatus;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface ArticleMapper extends BaseMapper<Article> {
    
    @Select("SELECT * FROM articles WHERE author_id = #{authorId}")
    List<Article> findByAuthorId(@Param("authorId") Long authorId);
    
    @Select("SELECT * FROM articles WHERE status = #{status}")
    List<Article> findByStatus(@Param("status") ArticleStatus status);
    
    @Select("SELECT * FROM articles WHERE author_id = #{authorId} AND status = #{status}")
    List<Article> findByAuthorIdAndStatus(@Param("authorId") Long authorId, @Param("status") ArticleStatus status);
    
    @Select("SELECT * FROM articles WHERE title LIKE '%' || #{keyword} || '%' OR content LIKE '%' || #{keyword} || '%'")
    List<Article> findByTitleOrContentContaining(@Param("keyword") String keyword);
    
    @Select("SELECT * FROM articles WHERE status = #{status} ORDER BY created_at DESC")
    List<Article> findPublishedArticlesOrderByCreatedAtDesc(@Param("status") ArticleStatus status);
    
    @Select("SELECT COUNT(*) FROM articles WHERE author_id = #{authorId}")
    Long countByAuthorId(@Param("authorId") Long authorId);
    
    @Select("SELECT MAX(id) FROM articles")
    Long getMaxId();
}
