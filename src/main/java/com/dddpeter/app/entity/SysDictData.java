package com.dddpeter.app.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

/**
 * 字典数据表
 */
@Data
@TableName("sys_dict_data")
public class SysDictData {
    
    @TableId(type = IdType.ASSIGN_ID)
    private Long dictCode;
    
    private Integer dictSort;
    
    private String dictLabel;
    
    private String dictValue;
    
    private String dictType;
    
    private String cssClass;
    
    private String listClass;
    
    private String isDefault;  // Y-是 N-否
    
    private String status;  // 0-正常 1-停用
    
    private String createBy;
    
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;
    
    private String updateBy;
    
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
    
    private String remark;
}

