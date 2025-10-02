package com.dddpeter.app.repository;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.dddpeter.app.entity.CommentLike;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

/**
 * 评论点赞Mapper接口
 */
@Mapper
public interface CommentLikeMapper extends BaseMapper<CommentLike> {
    
    /**
     * 检查用户是否已点赞该评论
     */
    @Select("SELECT COUNT(*) FROM comment_likes WHERE comment_id = #{commentId} AND nickname = #{nickname}")
    int checkLikeExists(@Param("commentId") Long commentId, @Param("nickname") String nickname);
}
