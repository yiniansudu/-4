package edit
{
   public class STypeConst
   {
      
      public static const SkillType_bullet:String = "bullet";
      
      public static const SkillType_jump:String = "jump";
      
      public static const SkillType_move:String = "move";
      
      public static const skillId:Object = {
         "field":"skillId",
         "v":0,
         "label":"指定技能Id",
         "type":"int"
      };
      
      public static const shootTime:Object = {
         "field":"shootTime",
         "v":1000,
         "label":"总时长毫秒",
         "type":"int"
      };
      
      public static const shootFrame:Object = {
         "field":"shootFrame",
         "v":3,
         "label":"第几帧开始",
         "type":"int"
      };
      
      public static const x:Object = {
         "field":"x",
         "v":0,
         "label":"偏移x",
         "type":"int"
      };
      
      public static const y:Object = {
         "field":"y",
         "v":0,
         "label":"偏移y",
         "type":"int"
      };
      
      public static const shootSpeedX:Object = {
         "field":"shootSpeedX",
         "v":100,
         "label":"水平速度",
         "type":"int"
      };
      
      public static const shootSpeedY:Object = {
         "field":"shootSpeedY",
         "v":0,
         "label":"垂直速度",
         "type":"int"
      };
      
      public static const onceSpeedY:Object = {
         "field":"onceSpeedY",
         "v":0,
         "label":"一次性速度Y",
         "type":"int"
      };
      
      public static const angle:Object = {
         "field":"angle",
         "v":0,
         "label":"角度0-360顺时针",
         "type":"int"
      };
      
      public static const startAngle:Object = {
         "field":"startAngle",
         "v":0,
         "label":"开始角度0-360顺时针",
         "type":"int"
      };
      
      public static const useDisAngle:Object = {
         "field":"useDisAngle",
         "v":0,
         "label":"开始用与目标的角度【1】是【0】否",
         "type":"int"
      };
      
      public static const fixedAssetDir:Object = {
         "field":"fixedAssetDir",
         "v":0,
         "label":"素材固定朝向\n【0】不作处理\n【1】朝右\n【-1】朝左\n",
         "type":"int"
      };
      
      public static const dir:Object = {
         "field":"dir",
         "v":0,
         "label":"子弹固定朝向\n【0】默认随角色朝向\n【1】朝右\n【-1】朝左\n",
         "type":"int"
      };
      
      public static const buffIds:Object = {
         "field":"buffIds",
         "v":"",
         "label":"buffId多个,隔开",
         "type":"array"
      };
      
      public static const buffId2s:Object = {
         "field":"buffId2s",
         "v":"",
         "label":"打中上buffId多个,隔开",
         "type":"array"
      };
      
      public static const buffId_has_interval:Object = {
         "field":"buffId_has_interval",
         "v":"",
         "label":"有等级的buffId多个,隔开，不要填等级",
         "type":"array"
      };
      
      public static const assetLink:Object = {
         "field":"assetLink",
         "v":"",
         "label":"特效链接",
         "type":"array"
      };
      
      public static const arrow:Object = {
         "field":"arrow",
         "v":1,
         "label":"可以旋转的子弹【1】是【0】否",
         "type":"int"
      };
      
      public static const alone:Object = {
         "field":"alone",
         "v":0,
         "label":"独立打击次数【1】是【0】否",
         "type":"int"
      };
      
      public static const stayGround:Object = {
         "field":"stayGround",
         "v":0,
         "label":"碰到地板、浮台，墙，停止【1】是【0】否",
         "type":"int"
      };
      
      public static const reverseCollideWall:Object = {
         "field":"reverseCollideWall",
         "v":0,
         "label":"碰墙反向【>=1】是【0】否",
         "type":"int"
      };
      
      public static const circleBody:Object = {
         "field":"circleBody",
         "v":0,
         "label":"创建球形刚体",
         "type":"int"
      };
      
      public static const locateTarget:Object = {
         "field":"locateTarget",
         "v":0,
         "label":"朝目标\n【0】不需要目标\n【1】玩家\n【12】-血量最多敌方\n【13】-前方血量最多敌方\n【14】-最近的敌人\n【11】-自己-\n【15】-仇恨最高\n【16】-前方最近的敌人\n【20】-屏幕边缘-怪\n【21】-屏幕左边缘-人坐骑用\n【22】-屏幕右边缘-人坐骑用\n【23】-屏幕正中央\n【24】-相对当前屏固定点\n【25】-优先玩家，仇恨最高X屏固定点Y\n【251】-优先玩家，仇恨最高Y屏固定点X\n【26】-定位敌人的x，释放者自身的y\n【27】-屏幕固定点随机一个x,y,x,y\n【28】-相对自己前方x,y\n【281】-法宝的玩家前方x,y\n【31】-相对自己前方(摄像机视野内)x,y\n【32】-根据自身在当前屏所处的x轴范围，\n\t取坐标x01,x02,x1,y1,x01,x02,x2,y2\n\t在x01-x02内取x1,y1\n【33】-仇恨最高X屏固定点Y\n【34】-自身X+偏移,屏固定点Y+偏移\n【341】-(召唤)自身X+偏移,屏固定点Y+偏移\n【35】-自身X+偏移,锁定Y轴最近+偏移\n【100】-classType特殊处理\n",
         "type":"int"
      };
      
      public static const locateCenter:Object = {
         "field":"locateCenter",
         "v":1,
         "label":"是否+自身中心偏移【1是0否】",
         "type":"int"
      };
      
      public static const changeDir:Object = {
         "field":"changeDir",
         "v":0,
         "label":"朝目标转向【1是0否】",
         "type":"int"
      };
      
      public static const fixedSpeed:Object = {
         "field":"fixedSpeed",
         "v":0,
         "label":"固定速度【1是0否】",
         "type":"int"
      };
      
      public static const calSpeedByDistance:Object = {
         "field":"calSpeedByDistance",
         "v":0,
         "label":"速度用距离算【1是0否】",
         "type":"int"
      };
      
      public static const dirToTarget:Object = {
         "field":"dirToTarget",
         "v":0,
         "label":"角度朝向目标【1是0否】",
         "type":"int"
      };
      
      public static const target:Object = {
         "field":"target",
         "v":1,
         "label":"1玩家位置",
         "type":"int"
      };
      
      public static const endSpeedY:Object = {
         "field":"endSpeedY",
         "v":0,
         "label":"线束后人物y速度",
         "type":"int"
      };
      
      public static const canMoveX:Object = {
         "field":"canMoveX",
         "v":0,
         "label":"人物是否可以左右移动【1】是【0】否",
         "type":"int"
      };
      
      public static const layerIndex:Object = {
         "field":"layerIndex",
         "v":-1,
         "label":"层级【100】角色【200】法宝【10】怪",
         "type":"int"
      };
      
      public static const attackedRemoveBuffs:Object = {
         "field":"attackedRemoveBuffs",
         "v":"",
         "label":"攻击到删除指定buff多个,隔开",
         "type":"array"
      };
      
      public static const targetFixedPos:Object = {
         "field":"targetFixedPos",
         "v":"0,",
         "label":"固定位置,隔开",
         "type":"array"
      };
      
      public static const collideGroundBomb:Object = {
         "field":"collideGroundBomb",
         "v":0,
         "label":"碰到地板爆炸【1】是【0】否",
         "type":"int"
      };
      
      public static const collideWallBomb:Object = {
         "field":"collideWallBomb",
         "v":0,
         "label":"碰到墙爆炸【1】是【0】否",
         "type":"int"
      };
      
      public static const gravMassScale:Object = {
         "field":"gravMassScale",
         "v":0,
         "label":"重力倍数",
         "type":"int"
      };
      
      public static const nextSkillId:Object = {
         "field":"nextSkillId",
         "v":0,
         "label":"nextSkillId下一技能id",
         "type":"int"
      };
      
      public static const nextInheritAngle:Object = {
         "field":"nextInheritAngle",
         "v":0,
         "label":"nextSkillId继承当前角度",
         "type":"int"
      };
      
      public static const nextInheritAngle2:Object = {
         "field":"nextInheritAngle2",
         "v":0,
         "label":"nextSkillId继承当前角度",
         "type":"int"
      };
      
      public static const assetNoVertical:Object = {
         "field":"assetNoVertical",
         "v":0,
         "label":"子弹反向时不反转",
         "type":"int"
      };
      
      public static const scaleVertical:Object = {
         "field":"scaleVertical",
         "v":0,
         "label":"子弹反向时要垂直",
         "type":"int"
      };
      
      public static const scaleVerticalBullet:Object = {
         "field":"scaleVerticalBullet",
         "v":0,
         "label":"子弹反向时要垂直",
         "type":"int"
      };
      
      public static const noDamge:Object = {
         "field":"noDamge",
         "v":0,
         "label":"没伤害",
         "type":"int"
      };
      
      public static const toClearShoot:Object = {
         "field":"toClearShoot",
         "v":1,
         "label":"toClearShoot结束速度置0",
         "type":"int"
      };
      
      public static const mids:Object = {
         "field":"mids",
         "v":"1,1",
         "label":"mids召唤[id,num,id,num....]",
         "type":"array"
      };
      
      public static const summonOffsetDir:Object = {
         "field":"summonOffsetDir",
         "v":1,
         "label":"summonOffsetDir \n根据召唤者的朝向偏移x【1】是【0】否",
         "type":"int"
      };
      
      public static const syncAcState:Object = {
         "field":"syncAcState",
         "v":1,
         "label":"syncAcState \n释放前检查是否当前动作【1】是【0】否",
         "type":"int"
      };
      
      public static const followAcState:Object = {
         "field":"followAcState",
         "v":0,
         "label":"followAcState \n释放的子弹是否要与当前动作同步存在\n【1】是【0】否",
         "type":"int"
      };
      
      public static const posArr:Object = {
         "field":"posArr",
         "v":0,
         "label":"posArr \n多个位置x1,y1,x2,y2",
         "type":"array"
      };
      
      public static const buff1:Object = {
         "field":"buff1",
         "v":0,
         "label":"给同一阵营上buff,多个,隔",
         "type":"array"
      };
      
      public static const buff2:Object = {
         "field":"buff2",
         "v":0,
         "label":"给敌方阵营上buff,多个,隔",
         "type":"array"
      };
      
      public static const width:Object = {
         "field":"width",
         "v":0,
         "label":"宽",
         "type":"int"
      };
      
      public static const height:Object = {
         "field":"height",
         "v":0,
         "label":"高",
         "type":"int"
      };
      
      public static const exitRemoveBuff:Object = {
         "field":"exitRemoveBuff",
         "v":1,
         "label":"离开范围就删除buff【1】是【0】否",
         "type":"int"
      };
      
      public static const isSzSkill:Object = {
         "field":"isSzSkill",
         "v":0,
         "label":"是否时装技【1】是【0】否",
         "type":"int"
      };
      
      public static const destroyDelay:Object = {
         "field":"destroyDelay",
         "v":0,
         "label":"子弹飞完停几毫秒后销毁",
         "type":"int"
      };
      
      public static const shootThrough:Object = {
         "field":"shootThrough",
         "v":0,
         "label":" 0一碰到就特效就消失  1继续向前;",
         "type":"int"
      };
      
      public static const useBulletPosition:Object = {
         "field":"useBulletPosition",
         "v":0,
         "label":" 1当前是下一段用当前位置",
         "type":"int"
      };
      
      public static const useTargetCenter:Object = {
         "field":"useTargetCenter",
         "v":0,
         "label":" 使用怪物表targetCenter",
         "type":"int"
      };
      
      public static const updateByBody_Dir:Object = {
         "field":"updateByBody_Dir",
         "v":1,
         "label":"更新body 默认要填1，\n不会移动的 填0用于继承父级的角度",
         "type":"int"
      };
      
      public static const delayShoot:Object = {
         "field":"delayShoot",
         "v":0,
         "label":" 延迟几毫秒移动",
         "type":"int"
      };
      
      public static const limitInScreen:Object = {
         "field":"limitInScreen",
         "v":0,
         "label":"坐标限制在当前屏内填1",
         "type":"int"
      };
      
      public static const delByDead:Object = {
         "field":"delByDead",
         "v":0,
         "label":"人死一起删除",
         "type":"int"
      };
      
      public static const reverseDir:Object = {
         "field":"reverseDir",
         "v":0,
         "label":"反向原本要朝的向",
         "type":"int"
      };
      
      public static const types:Array = [{
         "label":"跳跃",
         "type":"jump",
         "values":[shootFrame,shootSpeedX,shootSpeedY,shootTime,targetFixedPos,locateTarget,locateCenter,changeDir]
      },{
         "label":"移动",
         "type":"move",
         "values":[x,y,syncAcState,shootFrame,shootSpeedX,shootSpeedY,shootTime,targetFixedPos,locateTarget,locateCenter,fixedSpeed,calSpeedByDistance,toClearShoot]
      },{
         "label":"瞬移",
         "type":"teleport",
         "values":[shootFrame,x,y,locateTarget,locateCenter,posArr]
      },{
         "label":"下落",
         "type":"down",
         "values":[shootFrame,shootSpeedX,shootSpeedY]
      },{
         "label":"下落2",
         "type":"down2",
         "values":[shootFrame,shootSpeedX,shootSpeedY]
      },{
         "label":"加buff",
         "type":"addBuff",
         "values":[shootFrame,buffIds,buffId_has_interval]
      },{
         "label":"子弹",
         "type":"bullet",
         "values":[syncAcState,followAcState,assetLink,x,y,startAngle,shootFrame,shootSpeedX,shootSpeedY,onceSpeedY,shootTime,destroyDelay,arrow,alone,shootThrough,layerIndex,attackedRemoveBuffs,dir,scaleVerticalBullet,skillId,stayGround,reverseCollideWall,circleBody,collideGroundBomb,collideWallBomb,gravMassScale,nextSkillId,nextInheritAngle2,assetNoVertical,updateByBody_Dir,delayShoot,isSzSkill,delByDead,buffId2s]
      },{
         "label":"固定角度的子弹",
         "type":"bulletAngle",
         "values":[syncAcState,followAcState,assetLink,x,y,startAngle,angle,shootFrame,shootSpeedX,shootTime,destroyDelay,arrow,alone,shootThrough,locateTarget,locateCenter,layerIndex,attackedRemoveBuffs,dir,skillId,stayGround,reverseCollideWall,circleBody,collideGroundBomb,collideWallBomb,gravMassScale,nextSkillId,nextInheritAngle2,assetNoVertical,delayShoot,isSzSkill,delByDead,buffId2s]
      },{
         "label":"朝目标发射的子弹",
         "type":"bulletLocateTarget",
         "values":[syncAcState,followAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,shootTime,destroyDelay,arrow,alone,shootThrough,locateTarget,locateCenter,fixedAssetDir,dir,scaleVertical,attackedRemoveBuffs,skillId,nextSkillId,nextInheritAngle2,stayGround,collideGroundBomb,collideWallBomb,layerIndex,assetNoVertical,targetFixedPos,useBulletPosition,useTargetCenter,delayShoot,isSzSkill,delByDead,buffId2s,useDisAngle]
      },{
         "label":"朝目标素材不反转(3868普攻2)",
         "type":"bulletLocateTarget2",
         "values":[syncAcState,followAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,shootTime,alone,locateTarget,locateCenter,attackedRemoveBuffs,skillId,nextSkillId,nextInheritAngle2,stayGround,collideGroundBomb,collideWallBomb,layerIndex,delayShoot,isSzSkill,delByDead,buffId2s,useBulletPosition,useDisAngle,useTargetCenter]
      },{
         "label":"在目标出现的子弹",
         "type":"bulletLocate",
         "values":[syncAcState,followAcState,assetLink,x,y,startAngle,shootFrame,shootSpeedX,shootSpeedY,shootTime,arrow,alone,shootThrough,layerIndex,locateTarget,locateCenter,dirToTarget,nextSkillId,nextInheritAngle2,assetNoVertical,attackedRemoveBuffs,dir,skillId,stayGround,collideGroundBomb,collideWallBomb,targetFixedPos,delayShoot,isSzSkill,delByDead,buffId2s]
      },{
         "label":"在空中停留",
         "type":"gravity",
         "values":[shootFrame,shootTime,endSpeedY,canMoveX]
      },{
         "label":"打到人停止水平移动",
         "type":"stopMoveX",
         "values":[shootFrame,shootTime]
      },{
         "label":"跟随自身的子弹",
         "type":"bulletFollwSelf",
         "values":[syncAcState,followAcState,assetLink,x,y,shootFrame,shootTime,arrow,alone,shootThrough,layerIndex,attackedRemoveBuffs,dir,skillId,stayGround,collideGroundBomb,collideWallBomb,isSzSkill,delByDead,buffId2s]
      },{
         "label":"抛物线子弹",
         "type":"bulletParabola",
         "values":[syncAcState,followAcState,assetLink,x,y,shootSpeedX,shootSpeedY,shootFrame,shootTime,arrow,alone,shootThrough,layerIndex,locateTarget,locateCenter,targetFixedPos,attackedRemoveBuffs,dir,skillId,nextSkillId,stayGround,collideGroundBomb,collideWallBomb,isSzSkill,delByDead,buffId2s]
      },{
         "label":"转向",
         "type":"changeDir",
         "values":[shootFrame,dir,locateTarget,locateCenter,reverseDir]
      },{
         "label":"召唤",
         "type":"summon",
         "values":[shootFrame,mids,x,y,summonOffsetDir,locateTarget,targetFixedPos,locateCenter,limitInScreen,posArr,dir]
      },{
         "label":"范围buff",
         "type":"rangeBuff",
         "values":[syncAcState,followAcState,assetLink,x,y,width,height,shootFrame,shootSpeedX,shootSpeedY,shootTime,arrow,alone,layerIndex,locateTarget,locateCenter,dirToTarget,nextSkillId,attackedRemoveBuffs,dir,skillId,buff1,buff2,exitRemoveBuff,targetFixedPos]
      },{
         "label":"跟随敌方子弹不旋转",
         "type":"bulletFollowTarget",
         "values":[syncAcState,followAcState,assetLink,x,y,shootFrame,shootSpeedX,shootSpeedY,shootTime,destroyDelay,arrow,alone,shootThrough,locateTarget,locateCenter,fixedAssetDir,dir,scaleVertical,attackedRemoveBuffs,skillId,nextSkillId,nextInheritAngle2,stayGround,collideGroundBomb,collideWallBomb,layerIndex,assetNoVertical,isSzSkill,delByDead,buffId2s]
      }];
      
      public function STypeConst()
      {
         super();
      }
      
      public static function getLabel(param1:String) : String
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < types.length)
         {
            if(types[_loc2_].type == param1)
            {
               return types[_loc2_].label;
            }
            _loc2_++;
         }
         return null;
      }
      
      public static function getSkillData(param1:Object) : Object
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Object = {};
         _loc2_.type = param1.type;
         _loc4_ = 0;
         while(_loc4_ < param1.values.length)
         {
            _loc3_ = param1.values[_loc4_];
            _loc2_[_loc3_.field] = _loc3_.v;
            _loc4_++;
         }
         return _loc2_;
      }
   }
}

