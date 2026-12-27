package models.managers
{
   import com.game.engine.character.ActionState;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.BitmapUtils;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.engine.utils.StillFrames;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Singleton;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.NativeFactory;
   import dragonBones.objects.AnimationData;
   import dragonBones.objects.ArmatureData;
   import dragonBones.objects.DragonBonesData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   import models.configs.CommonConfig;
   import models.constants.BoatActionState;
   import models.vo.DungeonItemVO;
   import models.vo.MonsterConfigVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.Equipment;
   import utils.Debug;
   import viewers.component.WearComponent;
   import viewers.entitys.Entity;
   
   public class ManResourceManager extends Singleton
   {
      
      private static const AB_HB_SCALE:Number = 1;
      
      private static var hasChange:Object = {
         "2001":{
            "yf":[],
            "wq":[]
         },
         "2002":{
            "yf":[],
            "wq":[]
         },
         "2003":{
            "yf":[],
            "wq":[]
         },
         "2004":{
            "yf":[],
            "wq":[]
         },
         "2005":{
            "yf":[],
            "wq":[]
         },
         "2006":{
            "yf":[],
            "wq":[]
         },
         "2007":{
            "yf":[],
            "wq":[]
         },
         "2008":{
            "yf":[],
            "wq":[]
         },
         "2009":{
            "yf":[],
            "wq":[]
         },
         "2010":{
            "yf":[],
            "wq":[]
         },
         "20001":{
            "yf":[],
            "wq":[]
         },
         "20002":{
            "yf":[],
            "wq":[]
         },
         "20006":{
            "yf":[],
            "wq":[]
         },
         "20007":{
            "yf":[],
            "wq":[]
         },
         "20011":{
            "yf":[],
            "wq":[]
         },
         "20012":{
            "yf":[],
            "wq":[]
         },
         "2011":{
            "yf":[],
            "wq":[]
         },
         "2012":{
            "yf":[],
            "wq":[]
         },
         "2013":{
            "yf":[],
            "wq":[]
         },
         "2014":{
            "yf":[],
            "wq":[]
         },
         "2015":{
            "yf":[],
            "wq":[]
         }
      };
      
      private static const FILL:Boolean = false;
      
      private var _resource:Dictionary = new Dictionary();
      
      private var _resourceRole:Dictionary = new Dictionary();
      
      private var _ride:Object = {};
      
      private var _resourceMC:Dictionary = new Dictionary();
      
      private var _resourceClass:Dictionary = new Dictionary();
      private var _effectSource:Dictionary;
      
      private var _acLink:Dictionary = new Dictionary();
      
      public function ManResourceManager()
      {
         super();
      }
      
      public static function getIns() : ManResourceManager
      {
         return Singleton.getIns(ManResourceManager);
      }
      
      public function getTestSz() : Boolean
      {
         return false;
      }
      
      public function buildResourceByManByscale(param1:int, param2:AssetItem, param3:Boolean, param4:int = 1, param5:Boolean = false, param6:Boolean = false, param7:Number = 1) : void
      {
         var _loc14_:Object = null;
         var _loc8_:Object = null;
         var _loc11_:Class = null;
         var _loc15_:MovieClip = null;
         var _loc9_:* = undefined;
         var _loc19_:* = undefined;
         var _loc13_:String = null;
         var _loc16_:int = 0;
         var _loc12_:* = null;
         if(!param2)
         {
            return;
         }
         var _loc21_:Number = getTimer();
         SimpleTextLog.getIns().log2("_resource[manid]=" + _resource[param1],param1);
         if(_resource[param1])
         {
            _loc14_ = _resource[param1];
            for(var _loc18_ in _loc14_)
            {
               _loc8_ = _loc14_[_loc18_];
               if(_loc18_ == "ab")
               {
                  for each(var _loc10_ in _loc8_)
                  {
                     dispose(_loc10_);
                  }
               }
            }
         }
         _resource[param1]["ab"] = new Dictionary();
         var _loc20_:Array = param2.classLink.concat();
         SimpleTextLog.getIns().log2(param1,"alllink=",_loc20_);
         var _loc17_:Array = ActionState.NAMES;
         if(param6)
         {
            _loc17_ = BoatActionState.NAMES;
         }
         _loc16_ = 0;
         while(_loc16_ < _loc20_.length)
         {
            _loc12_ = _loc13_ = _loc20_[_loc16_];
            if(_loc13_.indexOf("ab_") == 0 || _loc13_.indexOf("hb_") == 0)
            {
               _loc15_ = _resourceMC[param1][_loc12_];
               if(!_loc15_)
               {
                  _loc11_ = param2.loaderInfo.applicationDomain.getDefinition(_loc12_) as Class;
                  _loc15_ = new _loc11_();
               }
               _loc9_ = Texture.drawMcToTextures(_loc15_,false,1,param7,true);
               _resourceMC[param1][_loc12_] = _loc15_;
               if(_loc13_.indexOf("ab_") == 0)
               {
                  _loc12_ = _loc12_.substr(3);
                  _loc19_ = Texture.drawMcToTextures(_loc15_,false,-1,param7,true);
                  _resource[param1]["ab"][_loc12_] = [_loc9_,_loc19_];
               }
               else if(_loc12_.indexOf("hb_") == 0)
               {
                  _loc12_ = _loc12_.substr(3);
                  _loc19_ = Texture.drawMcToTextures(_loc15_,false,-1,param7,true);
                  _resource[param1]["hb"][_loc12_] = [_loc9_,_loc19_];
               }
            }
            _loc16_++;
         }
      }
      
      public function buildResourceByMan(param1:int, param2:AssetItem, param3:Boolean, param4:int = 1, param5:Boolean = false, param6:Boolean = false, param7:Boolean = false, param8:Array = null, param9:ResourceVO = null) : void
      {
         var _loc17_:Number;
         var _loc30_:RoleConfigVO;
         var _loc18_:*;
         var _loc16_:*;
         var _loc32_:*;
         var _loc13_:Array;
         var _loc21_:int;
         var _loc25_:ResourceVO;
         var _loc33_:int;
         var _loc10_:MagicweaponVo;
         var _loc12_:RoleConfigVO;
         var _loc19_:Class;
         var _loc26_:MovieClip;
         var _loc11_:*;
         var _loc15_:*;
         var _loc24_:DungeonItemVO;
         var _loc23_:String;
         var _loc35_:Array;
         var _loc27_:int;
         var _loc29_:int;
         var _loc22_:String;
         var _loc28_:int;
         var _loc14_:Boolean;
         var _loc36_:int;
         var _loc31_:int;
         var _loc34_:Boolean;
         var _loc20_:String;
         LocalHold.showMsg("123");
         _loc13_ = null;
         _loc21_ = 0;
         _loc25_ = null;
         _loc33_ = 0;
         _loc10_ = null;
         _loc12_ = null;
         _loc19_ = null;
         _loc26_ = null;
         _loc11_ = undefined;
         _loc15_ = undefined;
         _loc24_ = null;
         _loc23_ = null;
         _loc35_ = null;
         _loc27_ = 0;
         _loc29_ = 0;
         _loc22_ = null;
         _loc28_ = 0;
         _loc14_ = false;
         _loc36_ = 0;
         _loc31_ = 0;
         _loc34_ = false;
         _loc20_ = null;
         _loc20_ = null;
         _loc20_ = null;
         if(!param2)
         {
            return;
         }
         _loc17_ = getTimer();
         SimpleTextLog.getIns().log2("_resource[manid]=" + _resource[param1],param1);
         if(_resource[param1])
         {
            return;
         }
         if(CommonConfig.dungeonActivityMonsterIDs && CommonConfig.getdungeonActivityMonsterOpen())
         {
            _loc13_ = CommonConfig.dungeonActivityMonsterIDs.split(";");
            _loc21_ = 0;
            while(_loc21_ < 1)
            {
               if(param1 == _loc13_[_loc21_] && _resource[_loc13_[0]])
               {
                  _resource[param1] = _resource[_loc13_[0]];
                  return;
               }
               _loc21_++;
            }
         }
         _loc30_ = ManModelManager.getIns().getManById(param1,null);
         if(_loc30_)
         {
            _loc33_ = _loc30_.resourcesId;
            _loc25_ = ResourceManager.getIns().getResourcesByID(_loc33_);
         }
         else
         {
            _loc10_ = ItemVoManager.getIns().getSwordVoById(param1);
            if(!_loc10_)
            {
               _loc10_ = ItemVoManager.getIns().getMagicweaponVoById(param1);
            }
            if(_loc10_)
            {
               _loc25_ = ResourceManager.getIns().getResourcesByID(_loc10_.resourceId);
            }
         }
         if(_loc25_)
         {
            for(_loc18_ in _resource)
            {
               _loc12_ = ManModelManager.getIns().getManById(_loc18_,null);
               if(_loc12_ && _loc12_ is MonsterConfigVO)
               {
                  if(_loc12_.resourcesId == _loc25_.resourcesId && !_resource[_loc18_].deleted)
                  {
                  }
               }
            }
         }
         _resource[param1] = new Dictionary();
         _resource[param1]["ac"] = new Dictionary();
         _resource[param1]["ac_draw_man"] = new Dictionary();
         _resource[param1]["ef"] = new Dictionary();
         _resource[param1]["ab"] = new Dictionary();
         _resource[param1]["hb"] = new Dictionary();
         _resourceMC[param1] = new Dictionary();
         if(param1 == 2001)
         {
            _effectSource = null;
         }
         _resourceClass[param1] = new Dictionary();
         var still:Object = StillFrames.forAsset(param2);
         _loc16_ = param2.classLink.concat();
         SimpleTextLog.getIns().log2(param1,"alllink=",_loc16_);
         if(!_loc25_)
         {
            _loc24_ = ManModelManager.getIns().getItemById(param1);
            if(_loc24_)
            {
               _loc25_ = ResourceManager.getIns().getResourcesByID(_loc24_.resourcesId);
            }
         }
         if(param5)
         {
            _loc16_ = ["idle","walk"];
            if(_loc25_ && _loc25_.resourceType == 13)
            {
            }
         }
         _loc32_ = ActionState.NAMES;
         if(param6)
         {
            _loc32_ = BoatActionState.NAMES;
         }
         if(param8 != null)
         {
            _loc32_ = param8;
            _loc35_ = [];
            _loc27_ = 0;
            while(_loc27_ < _loc32_.length)
            {
               _loc23_ = _loc32_[_loc27_];
               _loc29_ = _loc16_.length - 1;
               while(_loc29_ >= 0)
               {
                  _loc22_ = _loc16_[_loc29_];
                  if(_loc22_ == _loc23_ || _loc22_ == "ab_" + _loc23_ || _loc22_ == "hb_" + _loc23_ || _loc22_ == "ef_" + _loc23_)
                  {
                     _loc35_.push(_loc22_);
                  }
                  _loc29_--;
               }
               _loc27_++;
            }
            _loc16_ = _loc35_;
            _loc32_ = ActionState.NAMES.concat();
            _loc28_ = _loc32_.length - 1;
            while(_loc28_ >= 0)
            {
               _loc14_ = false;
               _loc36_ = 0;
               while(_loc36_ < _loc16_.length)
               {
                  if(_loc16_[_loc36_] == _loc32_[_loc28_])
                  {
                     _loc14_ = true;
                     break;
                  }
                  _loc36_++;
               }
               if(!_loc14_)
               {
                  _loc32_.splice(_loc28_,1);
               }
               _loc28_--;
            }
         }
         if(param1 == 3024)
         {
            param1;
         }
         _loc31_ = 0;
         while(_loc31_ < _loc32_.length)
         {
            _loc23_ = _loc32_[_loc31_];
            if(_loc16_.indexOf(_loc23_) >= 0)
            {
               try
               {
                  _loc19_ = param2.loaderInfo.applicationDomain.getDefinition(_loc23_) as Class;
               }
               catch(error:Error)
               {
                  _loc19_ = null;
                  remove(_loc16_,_loc23_);
               }
               if(_loc19_)
               {
                  _loc26_ = new _loc19_();
                  _loc26_.name = _loc23_;
                  _resourceMC[param1][_loc23_] = _loc26_;
                  _resourceClass[param1][_loc23_] = _loc19_;
                  _loc11_ = null;
                  if(UserModelManager.getIns().isRole(param1))
                  {
                     if(!_acLink[param1])
                     {
                        _acLink[param1] = [];
                     }
                     if(_acLink[param1].indexOf(_loc23_) == -1)
                     {
                        _acLink[param1].push(_loc23_);
                     }
                     remove(_loc16_,_loc23_);
                  }
                  else
                  {
                     // 只给新建的正向非角色动作提供提示，反向和攻击盒继续原路径。
                     var repeats:String = null;
                     if(still && still.hasOwnProperty(_loc23_) && getQualifiedClassName(_loc26_) == _loc23_)
                     {
                        repeats = still[_loc23_];
                     }
                     _loc11_ = Texture.drawMcToTextures(_loc26_,false,1,1,false,null,false,repeats);
                     _resource[param1]["ac"][_loc23_] = _loc11_;
                     remove(_loc16_,_loc23_);
                  }
                  if(param3)
                  {
                     if(_loc16_.indexOf("hb_" + _loc23_) == -1 && _loc23_ != "dead")
                     {
                        _loc34_ = false;
                        if(UserModelManager.getIns().isRole(param1))
                        {
                           _loc34_ = true;
                        }
                        if(param6 == false && !_loc34_)
                        {
                           _loc15_ = Texture.drawMcToTextures(_loc26_,false,-1,1,true);
                        }
                        if(!_loc34_)
                        {
                           _resource[param1]["hb"][_loc23_] = [_loc11_,_loc15_];
                        }
                     }
                  }
                  if(param3)
                  {
                     if(_loc16_.indexOf("ab_" + _loc23_) > -1)
                     {
                        _loc19_ = param2.loaderInfo.applicationDomain.getDefinition("ab_" + _loc23_) as Class;
                        _loc26_ = new _loc19_();
                        _loc26_.name = "ab_" + _loc23_ + "_manid=" + param1;
                        _loc11_ = Texture.drawMcToTextures(_loc26_,false,1,1,true);
                        if(param6 == false)
                        {
                           _loc15_ = Texture.drawMcToTextures(_loc26_,false,-1,1,true);
                        }
                        _resource[param1]["ab"][_loc23_] = [_loc11_,_loc15_];
                        remove(_loc16_,"ab_" + _loc23_);
                     }
                  }
                  if(_loc16_.indexOf("ef_" + _loc23_) >= 0)
                  {
                     _loc19_ = param2.loaderInfo.applicationDomain.getDefinition("ef_" + _loc23_) as Class;
                     _loc26_ = new _loc19_();
                     _loc26_.name = "ef_" + _loc23_ + "_manid=" + param1;
                     _loc11_ = Texture.drawMcToTextures(_loc26_,false);
                     _resource[param1]["ef"][_loc23_] = _loc11_;
                     remove(_loc16_,"ef_" + _loc23_);
                  }
               }
            }
            _loc31_++;
         }
         if(_loc16_.length > 0)
         {
            buildRemain(_loc16_,param2,param1);
         }
         if(param1 == 2001220)
         {
            param1;
         }
         if(_loc25_ && _loc25_.resourceType == 12)
         {
            SimpleTextLog.getIns().log2("==============resvo.resourceType==12","manid=" + param1);
            _loc20_ = _loc25_.getManBattleURL();
            SimpleTextLog.getIns().log2("allLink",_loc16_,"dragurl=" + _loc20_);
            buildActionByDragon(param1,_loc20_);
            param1;
            if(_loc25_.getManBattle2URL())
            {
               buildSkillByDragon(param1,_loc25_.getManBattle2URL());
            }
         }
         else if(_loc25_ && _loc25_.resourceType == 13)
         {
            SimpleTextLog.getIns().log2("==============resvo.resourceType==13","manid=" + param1);
            _loc20_ = _loc25_.getManBattleURL();
            if(_loc24_)
            {
               _loc20_ = _loc25_.getSeedURL();
            }
            SimpleTextLog.getIns().log2("allLink",_loc16_,"dragurl=" + _loc20_);
            buildActionByDragon13(param1,_loc20_);
            param1;
            if(_loc25_.getManBattle2URL())
            {
               buildSkillByDragon(param1,_loc25_.getManBattle2URL());
            }
         }
         else if(param9 && param9.resourceType == 13)
         {
            SimpleTextLog.getIns().log2("==============skillResvo.resourceType==13","manid=" + param1);
            _loc20_ = param9.getSkillNormalURL();
            SimpleTextLog.getIns().log2("allLink",_loc16_,"dragurl=" + _loc20_);
            param1;
            if(param9.getSkillBattle2URL())
            {
               buildSkillByDragon(param1,param9.getSkillBattle2URL());
            }
         }
      }
      
      private function buildActionByDragon(param1:int, param2:String) : void
      {
         var _loc4_:AssetItem = null;
         var _loc11_:int = 0;
         var _loc6_:AnimationData = null;
         var _loc8_:String = null;
         var _loc3_:int = 0;
         var _loc5_:* = undefined;
         var _loc7_:Armature = DragonResourceManager.getIns().getArmature(param2);
         if(!_loc7_)
         {
            _loc4_ = AssetManager.getIns().getAsset(param2);
            if(_loc4_)
            {
               DragonResourceManager.getIns().buildRes(param2,_loc4_.data);
               _loc7_ = DragonResourceManager.getIns().getArmature(param2);
            }
         }
         var _loc12_:Texture = Texture.empty(1,1);
         _loc11_ = 0;
         while(_loc11_ < _loc7_.armatureData.animationDataList.length)
         {
            _loc6_ = _loc7_.armatureData.animationDataList[_loc11_];
            _loc8_ = _loc6_.name;
            _loc3_ = Math.round(_loc6_.duration / 33);
            _loc5_ = new Vector.<Texture>();
            while(_loc3_ > 0)
            {
               _loc5_.push(_loc12_);
               _loc3_--;
            }
            if(!_resource[param1]["hb"]["idle"])
            {
               throw new Error(param1 + "-找不到hb_idle");
            }
            _resource[param1]["ac"][_loc8_] = _loc5_;
            if(!_resource[param1]["hb"][_loc8_])
            {
               _resource[param1]["hb"][_loc8_] = _resource[param1]["hb"]["idle"];
            }
            _loc11_++;
         }
         _resource[param1]["armature"] = param2;
         if(_loc7_)
         {
            _loc7_.dispose();
         }
      }
      
      private function buildActionByDragon13(param1:int, param2:String) : void
      {
         var _loc8_:ArmatureData = null;
         var _loc9_:int = 0;
         var _loc5_:AnimationData = null;
         var _loc6_:String = null;
         var _loc10_:int = 0;
         var _loc4_:* = undefined;
         var _loc11_:NativeFactory = DragonResourceManager.getIns().getFactory(param2);
         var _loc7_:Armature = DragonResourceManager.getIns().getArmature(param2);
         var _loc14_:Texture = Texture.empty(1,1);
         var _loc3_:Vector.<AnimationData> = new Vector.<AnimationData>();
         if(param1 == 20001)
         {
            _loc8_ = _loc11_.getSkeletonData("res").getArmatureDataByName("res_attack1_1");
            _loc3_ = _loc3_.concat(_loc8_.animationDataList);
         }
         _loc3_ = _loc3_.concat(_loc7_.armatureData.animationDataList);
         _loc9_ = 0;
         while(_loc9_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc9_];
            _loc6_ = _loc5_.name;
            _loc10_ = Math.round(_loc5_.duration / 33);
            _loc4_ = new Vector.<Texture>();
            while(_loc10_ > 0)
            {
               _loc4_.push(_loc14_);
               _loc10_--;
            }
            if(_resource[param1]["hb"]["idle"])
            {
            }
            _resource[param1]["ac"][_loc6_] = _loc4_;
            if(!_resource[param1]["hb"][_loc6_])
            {
               _resource[param1]["hb"][_loc6_] = _resource[param1]["hb"]["idle"];
            }
            SimpleTextLog.getIns().log2("[时长，动作名，帧数]=",_loc5_.duration,_loc6_,_loc4_.length);
            _loc9_++;
         }
         _resource[param1]["armature"] = param2;
         if(_loc7_)
         {
            _loc7_.dispose();
         }
      }
      
      private function buildSkillByDragon(param1:int, param2:Object) : void
      {
         var _loc13_:NativeFactory = null;
         var _loc9_:DragonBonesData = null;
         var _loc16_:int = 0;
         var _loc8_:ArmatureData = null;
         var _loc11_:Number = NaN;
         var _loc10_:int = 0;
         var _loc5_:AnimationData = null;
         var _loc6_:String = null;
         var _loc12_:int = 0;
         var _loc3_:* = undefined;
         var _loc7_:ResourceVO = null;
         var _loc4_:String = null;
         _loc13_ = null;
         SimpleTextLog.getIns().log2("buildSkillByDragon=",param1);
         var _loc15_:Texture = Texture.empty(1,1);
         _resource[param1]["actionSkillFactory"] = {};
         if(param2)
         {
            for each(_loc4_ in param2)
            {
               _loc13_ = DragonResourceManager.getIns().getFactory(_loc4_);
               _loc9_ = _loc13_.getSkeletonData("res");
               _loc16_ = 0;
               while(_loc16_ < _loc9_.armatureDataList.length)
               {
                  _loc8_ = _loc9_.armatureDataList[_loc16_];
                  _loc11_ = 1;
                  if(_loc4_.indexOf("2006/skill5") != -1)
                  {
                     _loc11_ = 0.7;
                  }
                  _resource[param1]["actionSkillFactory"][_loc8_.name] = {
                     "fac":_loc13_,
                     "scale":_loc11_
                  };
                  _loc10_ = 0;
                  while(_loc10_ < _loc8_.animationDataList.length)
                  {
                     _loc5_ = _loc8_.animationDataList[_loc10_];
                     _loc6_ = _loc5_.name;
                     if(!_resource[param1]["ac"][_loc6_])
                     {
                        _loc12_ = Math.round(_loc5_.duration / 33);
                        _loc3_ = new Vector.<Texture>();
                        while(_loc12_ > 0)
                        {
                           _loc3_.push(_loc15_);
                           _loc12_--;
                        }
                        _resource[param1]["ac"][_loc6_] = _loc3_;
                     }
                     _loc10_++;
                  }
                  _loc16_++;
               }
            }
            if(param1 == 20001)
            {
               _loc7_ = ResourceManager.getIns().getResourcesByID(ManModelManager.getIns().getManById(param1,"role").resourcesId);
               _loc4_ = _loc7_.getManBattleURL();
               _loc13_ = DragonResourceManager.getIns().getFactory(_loc4_);
               _resource[param1]["actionSkillFactory"]["res_attack1_1"] = {
                  "fac":_loc13_,
                  "scale":1
               };
            }
         }
         var _loc14_:Object = _resource[param1]["actionSkillFactory"];
      }
      
      public function buildResourceByManBYStack(param1:int, param2:AssetItem, param3:Boolean, param4:int = 1, param5:Boolean = false, param6:Boolean = false) : void
      {
         var _loc7_:Array = null;
         var _loc8_:Number = getTimer();
         var _loc9_:Array = ActionState.NAMES;
         LocalHold.showMsg("123");
         if(!_resource[param1])
         {
            LocalHold.showMsg("234");
            _loc7_ = param2.classLink.concat();
            _resource[param1] = new Dictionary();
            _resource[param1]["ac"] = new Dictionary();
            _resource[param1]["ef"] = new Dictionary();
            _resource[param1]["ab"] = new Dictionary();
            _resource[param1]["hb"] = new Dictionary();
         }
      }
      
      private function buildResourceByRole(param1:Number, param2:Number, param3:Equipment, param4:Boolean, param5:UserVO, param6:Boolean, param7:Boolean) : void
      {
         var _loc21_:Boolean = false;
         var _loc32_:int = 0;
         var _loc29_:ResourceVO = null;
         var _loc20_:Boolean = false;
         var _loc8_:FashionVo = null;
         _loc8_ = null;
         var _loc26_:MovieClip = null;
         var _loc9_:* = undefined;
         var _loc30_:int = 0;
         var _loc25_:String = null;
         var _loc33_:Array = null;
         var _loc23_:Boolean = false;
         var _loc13_:* = undefined;
         var _loc35_:int = 0;
         var _loc34_:int = 0;
         var _loc15_:int = 0;
         var _loc22_:int = 0;
         _loc22_ = 0;
         var _loc18_:* = 0;
         var _loc12_:int = 0;
         var _loc27_:int = 0;
         var _loc10_:String = param1 + "_" + param2;
         if(!_resourceRole[_loc10_])
         {
            _resourceRole[_loc10_] = new Dictionary();
            _resourceRole[_loc10_]["ac"] = new Dictionary();
            _resourceRole[_loc10_]["ac_old"] = new Dictionary();
            for(var _loc28_ in _resource[param2]["ac"])
            {
               _resourceRole[_loc10_]["ac"][_loc28_] = _resource[param2]["ac"][_loc28_].concat();
            }
            _resourceRole[_loc10_]["ac_draw_man"] = new Dictionary();
            _resourceRole[_loc10_]["ef"] = _resource[param2]["ef"];
            _resourceRole[_loc10_]["ab"] = _resource[param2]["ab"];
            _resourceRole[_loc10_]["hb"] = _resource[param2]["hb"];
            if(_resource[param2]["armature"])
            {
               _loc21_ = true;
               _resourceRole[_loc10_]["armature"] = _resource[param2]["armature"];
            }
            if(_resource[param2]["actionSkillFactory"])
            {
               _loc21_ = true;
               _resourceRole[_loc10_]["actionSkillFactory"] = _resource[param2]["actionSkillFactory"];
            }
         }
         _loc21_ = Boolean(_resourceRole[_loc10_]["armature"]);
         var _loc19_:String = "";
         if(param5 && UserModelManager.isProfession2(param5.charID))
         {
            _loc19_ = "Two";
         }
         param5.fashions = [];
         var _loc36_:int = -1;
         var _loc14_:int = 1;
         if(param3 && param3.armor)
         {
            _loc36_ = param3.armor.id;
            _loc32_ = ItemVoManager.getIns().getEquipmentVoById(_loc36_).resourceId;
            _loc29_ = ResourceManager.getIns().getResourcesByID(_loc32_);
            _loc14_ = _loc29_.frame;
         }
         if(param3 && param3.suit && param5.getShowFashioin())
         {
            _loc36_ = param3.suit.id;
            _loc32_ = ItemVoManager.getIns().getFashionVoById(_loc36_).resourceId;
            _loc29_ = ResourceManager.getIns().getResourcesByID(_loc32_);
            _loc14_ = _loc29_.frame;
            _loc20_ = true;
         }
         if(param5.equipments["wardRobeArmor" + _loc19_] && param5.equipments["wardRobeArmor" + _loc19_] > 0)
         {
            _loc36_ = int(param5.equipments["wardRobeArmor" + _loc19_]);
            _loc20_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc36_));
            if(_loc20_)
            {
               _loc32_ = ItemVoManager.getIns().getFashionVoById(_loc36_).resourceId;
            }
            else
            {
               _loc32_ = ItemVoManager.getIns().getEquipmentVoById(_loc36_).resourceId;
            }
            _loc29_ = ResourceManager.getIns().getResourcesByID(_loc32_);
            _loc14_ = _loc29_.frame;
         }
         if(_loc20_)
         {
            _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc36_);
            if(_loc8_ && _loc8_.originalFashionId)
            {
               param5.fashions.push(_loc8_);
            }
         }
         param5.currEqiups = [_loc14_,_loc36_];
         var _loc11_:int = -1;
         var _loc16_:int = 1;
         _loc20_ = false;
         if(param3 && param3.weapon)
         {
            _loc11_ = param3.weapon.id;
            _loc32_ = ItemVoManager.getIns().getEquipmentVoById(_loc11_).resourceId;
            _loc29_ = ResourceManager.getIns().getResourcesByID(_loc32_);
            _loc16_ = _loc29_.frame;
         }
         else if(param3 && param3.weaponTwo)
         {
            _loc11_ = param3.weaponTwo.id;
            _loc32_ = ItemVoManager.getIns().getEquipmentVoById(_loc11_).resourceId;
            _loc29_ = ResourceManager.getIns().getResourcesByID(_loc32_);
            _loc16_ = _loc29_.frame;
         }
         if(param3 && param3.fashionWeapon && param5.getShowFashioin())
         {
            _loc11_ = param3.fashionWeapon.id;
            _loc32_ = ItemVoManager.getIns().getFashionVoById(_loc11_).resourceId;
            _loc29_ = ResourceManager.getIns().getResourcesByID(_loc32_);
            _loc16_ = _loc29_.frame;
            _loc20_ = true;
         }
         if(param5.equipments["wardRobeWeapon" + _loc19_] && param5.equipments["wardRobeWeapon" + _loc19_] > 0)
         {
            _loc11_ = int(param5.equipments["wardRobeWeapon" + _loc19_]);
            _loc20_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc11_));
            if(_loc20_)
            {
               _loc32_ = ItemVoManager.getIns().getFashionVoById(_loc11_).resourceId;
            }
            else
            {
               _loc32_ = ItemVoManager.getIns().getEquipmentVoById(_loc11_).resourceId;
            }
            _loc29_ = ResourceManager.getIns().getResourcesByID(_loc32_);
            _loc16_ = _loc29_.frame;
         }
         if(_loc20_)
         {
            _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc11_);
            if(_loc8_ && _loc8_.originalFashionId)
            {
               param5.fashions.push(_loc8_);
            }
         }
         param5.currEqiups.push(_loc16_,_loc11_);
         if(param3 && param3.yfFrame == _loc14_ && param3.wqFrame == _loc16_ && param7 == false)
         {
            SimpleTextLog.getIns().logErr("eq check=",param3.yfFrame,_loc14_,param3.wqFrame,_loc16_,param5.name,_loc11_,_loc36_);
            if(hasChange[param2].yf.indexOf(param3.yfFrame) > -1 && hasChange[param2].wq.indexOf(param3.wqFrame) > -1)
            {
               return;
            }
         }
         if(1 == _loc14_ && 1 == _loc16_)
         {
         }
         if(_loc21_)
         {
         }
         var _loc31_:Number = getTimer();
         var _loc17_:Array = _acLink[param2];
         if(!_loc17_)
         {
            return;
         }
         var _loc24_:Array = ActionState.NAMES;
         if(param4)
         {
            _loc24_ = ["idle","walk"];
         }
         if(param5.charID == 2010)
         {
            _loc24_ = _loc24_.concat(ActionState.NAMES_BLM2);
            _loc17_ = _loc17_.concat(ActionState.NAMES_BLM2);
         }
         else if(param5.charID == 2006)
         {
            _loc24_ = _loc24_.concat(ActionState.NAMES_WK2);
            _loc17_ = _loc17_.concat(ActionState.NAMES_WK2);
         }
         if(param5.isPk)
         {
         }
         _loc30_ = 0;
         for(; _loc30_ < _loc24_.length; _loc30_++)
         {
            _loc25_ = _loc24_[_loc30_];
            if(_loc17_.indexOf(_loc25_) >= 0)
            {
               if(_loc21_)
               {
                  _loc26_ = _resourceMC[param2][_loc25_];
                  if(!_loc26_)
                  {
                     continue;
                  }
                  _loc33_ = _loc26_.draw_man || [];
                  SimpleTextLog.getIns().log2("1m.draw_man-" + _loc25_ + "=",_loc33_);
                  if(_loc33_.length == 0 && _resourceRole[_loc10_]["ac_draw_man"][_loc25_])
                  {
                     continue;
                  }
                  SimpleTextLog.getIns().log2("2m.draw_man-" + _loc25_);
               }
               // 构造前即取走，防止换装、重入或后续实例再次使用。
               var effectSource:Dictionary = null;
               if(param2 == 2001 && _loc25_ == "effect5")
               {
                  effectSource = _effectSource;
                  _effectSource = null;
               }
               _loc26_ = new _resourceClass[param2][_loc25_]();
               _loc26_.name = _loc25_ + "_manid=" + param2;
               _loc26_.gotoAndStop(1);
               changeFashion(_loc26_,_loc14_,"fashion_yf");
               changeFashion(_loc26_,_loc16_,"fashion_wq");
               if(_loc21_)
               {
                  _loc23_ = Boolean(_resourceRole[_loc10_]["ac_draw_man"][_loc25_]);
                  SimpleTextLog.getIns().log2("原来有画过完整的=" + _loc23_,_loc25_);
               }
               _loc13_ = _resourceRole[_loc10_]["ac"][_loc25_];
               if(_loc13_)
               {
                  // 仅第一次完整生成。换装时仍按 draw_man 逐槽重绘，包含换回初始装备。
                  var roleRepeats:String = null;
                  if(effectSource && _loc21_ && !_loc23_ && _loc14_ == 1 && _loc16_ == 1)
                  {
                     roleRepeats = StillFrames.forDefaultEffect(_loc26_,_resourceClass[param2],effectSource);
                  }
                  _loc9_ = Texture.drawMcToTextures(_loc26_,false,1,1,false,_loc23_ ? _loc26_.draw_man : null,param2 == 2002 || param2 == 2003 || param2 == 2004 || param2 == 2008 || param2 == 2009 || param2 == 2011 || param2 == 2012 || param2 == 2013 || param2 == 2014 || param2 == 2015 || param2 == 20011,roleRepeats);
                  if(_loc23_)
                  {
                     SimpleTextLog.getIns().log2("ts.length=" + _loc9_.length,"ots.length=" + _loc13_.length);
                     _loc35_ = 0;
                     while(_loc35_ < _loc26_.draw_man.length)
                     {
                        if(typeof _loc26_.draw_man[_loc35_] == "object")
                        {
                           _loc34_ = 0;
                           while(_loc34_ < _loc26_.draw_man[_loc35_].length)
                           {
                              _loc15_ = _loc26_.draw_man[_loc35_][0] - 1;
                              _loc22_ = _loc26_.draw_man[_loc35_][_loc34_] - 1;
                              _loc13_[_loc22_] = _loc9_[_loc15_];
                              _loc34_++;
                           }
                        }
                        else if(typeof _loc26_.draw_man[_loc35_] == "number")
                        {
                           _loc18_ = _loc22_ = _loc26_.draw_man[_loc35_] - 1;
                           if(_loc22_ < 0)
                           {
                              _loc12_ = _loc35_ + _loc26_.draw_man[_loc35_];
                              _loc18_ = int(_loc26_.draw_man[_loc12_]);
                              _loc22_ = _loc18_ - _loc26_.draw_man[_loc35_];
                              _loc22_--;
                              _loc18_--;
                           }
                           _loc13_[_loc22_] = _loc9_[_loc18_];
                        }
                        _loc35_++;
                     }
                  }
                  else
                  {
                     _loc13_.splice(0,_loc13_.length);
                     _loc27_ = 0;
                     while(_loc27_ < _loc9_.length)
                     {
                        _loc13_.push(_loc9_[_loc27_]);
                        _loc27_++;
                     }
                  }
               }
               else
               {
                  _loc9_ = Texture.drawMcToTextures(_loc26_,false,1,1,false,null,param2 == 2002 || param2 == 2003 || param2 == 2004 || param2 == 2008 || param2 == 2009 || param2 == 2011 || param2 == 2012 || param2 == 2013 || param2 == 2014 || param2 == 2015 || param2 == 20011);
                  _resourceRole[_loc10_]["ac"][_loc25_] = _loc9_;
               }
               _resourceRole[_loc10_]["ac_draw_man"][_loc25_] = _loc9_;
            }
         }
         if(param3)
         {
            hasChange[param2].yf.push(param3.yfFrame);
            hasChange[param2].wq.push(param3.wqFrame);
            param3.yfFrame = _loc14_;
            param3.wqFrame = _loc16_;
         }
      }
      
      private function okFash(param1:Vector.<Texture>, param2:Vector.<Texture>) : void
      {
         var _loc3_:int = 0;
         param1.splice(0,param1.length);
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            param1.push(param2[_loc3_]);
            _loc3_++;
         }
      }
      
      public function buildResourceByRoleInBattle(param1:Number, param2:Number, param3:Equipment, param4:UserVO, param5:Boolean, param6:Boolean) : void
      {
         LocalHold.showMsg("1234");
         var _loc9_:int = 0;
         var _loc10_:ResourceVO = null;
         var _loc11_:String = null;
         var _loc8_:AssetItem = null;
         if(!_resource[param2])
         {
            _loc9_ = ManModelManager.getIns().getManById(param2,null).resourcesId;
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc9_);
            _loc11_ = _loc10_.getManBattleURLS()[0];
            _loc8_ = AssetManager.getIns().getAsset(_loc11_);
            buildResourceByMan(param2,_loc8_,true);
         }
         LocalHold.showMsg("234");
         var _loc7_:Boolean = false;
         LocalHold.showMsg("345");
         if(param4 && param4.isTown)
         {
            _loc7_ = true;
         }
         LocalHold.showMsg("456");
         buildResourceByRole(param1,param2,param3,_loc7_,param4,param5,param6);
      }
      
      public function buildResourceByRoleInBattleShowFashion(param1:Number, param2:Number, param3:Equipment, param4:UserVO, param5:Boolean, param6:Boolean) : void
      {
         var _loc11_:int = 0;
         var _loc9_:ResourceVO = null;
         var _loc15_:Boolean = false;
         var _loc8_:FashionVo = null;
         _loc8_ = null;
         var _loc7_:Boolean = false;
         if(param4 && param4.isTown)
         {
            _loc7_ = true;
         }
         var _loc14_:String = "";
         if(param4 && UserModelManager.isProfession2(param4.charID))
         {
            _loc14_ = "Two";
         }
         param4.fashions = [];
         var _loc16_:int = -1;
         var _loc12_:int = 1;
         if(param3 && param3.armor)
         {
            _loc16_ = param3.armor.id;
            _loc11_ = ItemVoManager.getIns().getEquipmentVoById(_loc16_).resourceId;
            _loc9_ = ResourceManager.getIns().getResourcesByID(_loc11_);
            _loc12_ = _loc9_.frame;
         }
         if(param3 && param3.suit && param4.getShowFashioin())
         {
            _loc16_ = param3.suit.id;
            _loc11_ = ItemVoManager.getIns().getFashionVoById(_loc16_).resourceId;
            _loc9_ = ResourceManager.getIns().getResourcesByID(_loc11_);
            _loc12_ = _loc9_.frame;
            _loc15_ = true;
         }
         if(param4.equipments["wardRobeArmor" + _loc14_] && param4.equipments["wardRobeArmor" + _loc14_] > 0)
         {
            _loc16_ = int(param4.equipments["wardRobeArmor" + _loc14_]);
            _loc15_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc16_));
            if(_loc15_)
            {
               _loc11_ = ItemVoManager.getIns().getFashionVoById(_loc16_).resourceId;
            }
            else
            {
               _loc11_ = ItemVoManager.getIns().getEquipmentVoById(_loc16_).resourceId;
            }
            _loc9_ = ResourceManager.getIns().getResourcesByID(_loc11_);
            _loc12_ = _loc9_.frame;
         }
         if(_loc15_)
         {
            _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc16_);
            if(_loc8_ && _loc8_.originalFashionId)
            {
               param4.fashions.push(_loc8_);
            }
         }
         var _loc10_:int = -1;
         var _loc13_:int = 1;
         _loc15_ = false;
         if(param3 && param3.weapon)
         {
            _loc10_ = param3.weapon.id;
            _loc11_ = ItemVoManager.getIns().getEquipmentVoById(_loc10_).resourceId;
            _loc9_ = ResourceManager.getIns().getResourcesByID(_loc11_);
            _loc13_ = _loc9_.frame;
         }
         else if(param3 && param3.weaponTwo)
         {
            _loc10_ = param3.weaponTwo.id;
            _loc11_ = ItemVoManager.getIns().getEquipmentVoById(_loc10_).resourceId;
            _loc9_ = ResourceManager.getIns().getResourcesByID(_loc11_);
            _loc13_ = _loc9_.frame;
         }
         if(param3 && param3.fashionWeapon && param4.getShowFashioin())
         {
            _loc10_ = param3.fashionWeapon.id;
            _loc11_ = ItemVoManager.getIns().getFashionVoById(_loc10_).resourceId;
            _loc9_ = ResourceManager.getIns().getResourcesByID(_loc11_);
            _loc13_ = _loc9_.frame;
            _loc15_ = true;
         }
         if(param4.equipments["wardRobeWeapon" + _loc14_] && param4.equipments["wardRobeWeapon" + _loc14_] > 0)
         {
            _loc10_ = int(param4.equipments["wardRobeWeapon" + _loc14_]);
            _loc15_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc10_));
            if(_loc15_)
            {
               _loc11_ = ItemVoManager.getIns().getFashionVoById(_loc10_).resourceId;
            }
            else
            {
               _loc11_ = ItemVoManager.getIns().getEquipmentVoById(_loc10_).resourceId;
            }
            _loc9_ = ResourceManager.getIns().getResourcesByID(_loc11_);
            _loc13_ = _loc9_.frame;
         }
         if(_loc15_)
         {
            _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc10_);
            if(_loc8_ && _loc8_.originalFashionId)
            {
               param4.fashions.push(_loc8_);
            }
         }
      }
      
      public function buildResourceByRoleInTown(param1:Number, param2:Number, param3:Equipment, param4:UserVO) : void
      {
         buildResourceByRole(param1,param2,param3,true,param4,false,false);
      }
      
      private function changeFashion(param1:MovieClip, param2:int, param3:String) : void
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:String = null;
         if(param3 == "fashion_cb")
         {
            return;
         }
         _loc6_ = 0;
         while(_loc6_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc6_) as MovieClip;
            if(_loc4_)
            {
               _loc5_ = getQualifiedClassName(_loc4_);
               if(_loc5_.indexOf(param3) > -1)
               {
                  _loc4_.gotoAndStop(param2);
               }
            }
            _loc6_++;
         }
      }
      
      private function buildRemain(param1:Array, param2:AssetItem, param3:int) : void
      {
         var _loc6_:Class = null;
         var _loc8_:MovieClip = null;
         var _loc5_:* = undefined;
         var _loc4_:* = undefined;
         var _loc9_:int = 0;
         var _loc7_:String = null;
         _loc9_ = 0;
         for(; _loc9_ < param1.length; _loc9_++)
         {
            _loc7_ = param1[_loc9_];
            if(!(_loc7_ == "ride" || _loc7_.indexOf("fashion_") > -1))
            {
               if(!(_loc7_.indexOf("mc_") > -1 || _loc7_.indexOf("cb_") > -1))
               {
                  _loc6_ = param2.loaderInfo.applicationDomain.getDefinition(_loc7_) as Class;
                  try
                  {
                     _loc8_ = new _loc6_();
                  }
                  catch(error:Error)
                  {
                     _resource[param3]["ac"][_loc7_] = _loc6_;
                     continue;
                  }
                  if(param3 == 2010 || param3 == 2006)
                  {
                     _resourceClass[param3][_loc7_] = _loc6_;
                  }
                  _loc8_.name = _loc7_ + "_manid=" + param3;
                  if(_loc7_.indexOf("ab_") == 0 || _loc7_.indexOf("hb_") == 0)
                  {
                     _loc5_ = Texture.drawMcToTextures(_loc8_,false,1,1,true);
                  }
                  else
                  {
                     var repeats:String = StillFrames.forNewEffect(param2,param3,_loc7_,_loc8_);
                     if(param3 == 2001 && _loc7_ == "effect5_1")
                     {
                        _effectSource = repeats ? StillFrames.approvedSource(param2,_resourceClass[param3]) : null;
                     }
                     _loc5_ = Texture.drawMcToTextures(_loc8_,false,1,1,false,null,false,repeats);
                  }
                  if(_loc7_.indexOf("ab_") == 0)
                  {
                     _resourceMC[param3][_loc7_] = _loc8_;
                     _loc7_ = _loc7_.substr(3);
                     _loc4_ = Texture.drawMcToTextures(_loc8_,false,-1,1,true);
                     _resource[param3]["ab"][_loc7_] = [_loc5_,_loc4_];
                  }
                  else if(_loc7_.indexOf("hb_") == 0)
                  {
                     _loc7_ = _loc7_.substr(3);
                     _loc4_ = Texture.drawMcToTextures(_loc8_,false,-1,1,true);
                     _resource[param3]["hb"][_loc7_] = [_loc5_,_loc4_];
                     Debug.log("------------------------------------------","hb_" + _loc7_,"manid=" + param3);
                  }
                  else
                  {
                     _resource[param3]["ac"][_loc7_] = _loc5_;
                  }
               }
            }
         }
      }
      
      private function remove(param1:Array, param2:String) : *
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] == param2)
            {
               return param1.splice(_loc3_,1);
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function getResourceByManId(param1:int) : Dictionary
      {
         return _resource[param1];
      }
      
      public function getRideByCharIdDragon(param1:String, param2:UserVO, param3:WearComponent) : Armature
      {
         var _loc4_:NativeFactory = DragonResourceManager.getIns().getFactory(param1);
         var _loc5_:Armature = DragonResourceManager.getIns().getArmature(param1,"ride");
         wear(_loc5_,param2.equipments,param2,null,param3);
         return _loc5_;
      }
      
      public function getRideByCharId(param1:int, param2:AssetItem, param3:String, param4:UserVO) : MovieClip
      {
         var _loc12_:String;
         var _loc15_:Equipment;
         var _loc14_:int;
         var _loc10_:int;
         var _loc7_:int;
         var _loc11_:int;
         var _loc9_:MovieClip = null;
         var _loc5_:Class = null;
         var _loc8_:int = 0;
         var _loc6_:ResourceVO = null;
         var _loc13_:Boolean = false;
         if(_ride[param1])
         {
            _loc9_ = _ride[param1];
         }
         else
         {
            try
            {
               _loc5_ = param2.loaderInfo.applicationDomain.getDefinition("ride") as Class;
               _loc9_ = new _loc5_();
               _loc9_.name = "ride_manid=" + param1;
            }
            catch(error:Error)
            {
               return null;
            }
         }
         _loc12_ = "";
         if(UserModelManager.isProfession2(param4.charID))
         {
            _loc12_ = "Two";
         }
         _loc15_ = param4.equipments;
         _loc14_ = -1;
         _loc10_ = 1;
         if(_loc15_ && _loc15_.armor)
         {
            _loc14_ = _loc15_.armor.id;
            _loc8_ = ItemVoManager.getIns().getEquipmentVoById(_loc14_).resourceId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc8_);
            _loc10_ = _loc6_.frame;
         }
         if(_loc15_ && _loc15_.suit && param4.getShowFashioin())
         {
            _loc14_ = _loc15_.suit.id;
            _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc14_).resourceId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc8_);
            _loc10_ = _loc6_.frame;
         }
         if(param4.equipments["wardRobeArmor" + _loc12_] && param4.equipments["wardRobeArmor" + _loc12_] > 0)
         {
            _loc14_ = int(param4.equipments["wardRobeArmor" + _loc12_]);
            _loc13_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc14_));
            if(_loc13_)
            {
               _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc14_).resourceId;
            }
            else
            {
               _loc8_ = ItemVoManager.getIns().getEquipmentVoById(_loc14_).resourceId;
            }
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc8_);
            _loc10_ = _loc6_.frame;
         }
         param4.currEqiups = [_loc10_,_loc14_];
         _loc7_ = -1;
         _loc11_ = 1;
         if(_loc15_ && _loc15_.weapon)
         {
            _loc7_ = _loc15_.weapon.id;
            _loc8_ = ItemVoManager.getIns().getEquipmentVoById(_loc7_).resourceId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc8_);
            _loc11_ = _loc6_.frame;
         }
         else if(_loc15_ && _loc15_.weaponTwo)
         {
            _loc7_ = _loc15_.weaponTwo.id;
            _loc8_ = ItemVoManager.getIns().getEquipmentVoById(_loc7_).resourceId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc8_);
            _loc11_ = _loc6_.frame;
         }
         if(_loc15_ && _loc15_.fashionWeapon && param4.getShowFashioin())
         {
            _loc7_ = _loc15_.fashionWeapon.id;
            _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc7_).resourceId;
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc8_);
            _loc11_ = _loc6_.frame;
         }
         if(param4.equipments["wardRobeWeapon" + _loc12_] && param4.equipments["wardRobeWeapon" + _loc12_] > 0)
         {
            _loc7_ = int(param4.equipments["wardRobeWeapon" + _loc12_]);
            _loc13_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc7_));
            if(_loc13_)
            {
               _loc8_ = ItemVoManager.getIns().getFashionVoById(_loc7_).resourceId;
            }
            else
            {
               _loc8_ = ItemVoManager.getIns().getEquipmentVoById(_loc7_).resourceId;
            }
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc8_);
            _loc11_ = _loc6_.frame;
         }
         param4.currEqiups.push(_loc11_,_loc7_);
         changeFashion(_loc9_,_loc10_,"fashion_yf");
         changeFashion(_loc9_,_loc11_,"fashion_wq");
         changeFashion(_loc9_,-1,"fashion_cb");
         _ride[param1] = _loc9_;
         return _loc9_;
      }
      
      public function getResourceByRoleId(param1:Number, param2:int) : Dictionary
      {
         var _loc3_:String = param1 + "_" + param2;
         return _resourceRole[_loc3_];
      }
      
      public function destroy() : void
      {
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.ReSetEq();
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.ReSetEq();
         }
         removeM();
         removeR();
         DragonResourceManager.getIns().destroy();
      }
      
      public function clearMonster(param1:int) : void
      {
         var _loc7_:* = undefined;
         var _loc2_:Object = null;
         var _loc8_:int = 0;
         for(var _loc6_ in _resource)
         {
            if(_loc6_ == param1.toString())
            {
               _loc7_ = _resource[_loc6_];
               for(var _loc3_ in _loc7_)
               {
                  _loc2_ = _loc7_[_loc3_];
                  if(_loc3_ == "ac" || _loc3_ == "ef")
                  {
                     for each(var _loc5_ in _loc2_)
                     {
                        replace(_loc5_);
                     }
                  }
                  else
                  {
                     for each(var _loc4_ in _loc2_)
                     {
                        _loc8_ = 0;
                        while(_loc8_ < _loc4_.length)
                        {
                           replace(_loc4_[_loc8_]);
                           _loc8_++;
                        }
                     }
                  }
               }
               delete _resource[_loc6_];
               delete _resourceClass[_loc6_];
               delete _resourceMC[_loc6_];
            }
         }
      }
      
      private function removeR() : void
      {
         var _loc6_:* = undefined;
         var _loc1_:Object = null;
         var _loc7_:int = 0;
         for(var _loc5_ in _resourceRole)
         {
            _loc6_ = _resourceRole[_loc5_];
            for(var _loc2_ in _loc6_)
            {
               _loc1_ = _loc6_[_loc2_];
               if(_loc2_ == "ac" || _loc2_ == "ef")
               {
                  for each(var _loc4_ in _loc1_)
                  {
                     dispose(_loc4_);
                  }
               }
               else
               {
                  for each(var _loc3_ in _loc1_)
                  {
                     if(_loc2_ == "actionSkillFactory")
                     {
                        if(_loc3_.fac)
                        {
                           _loc3_.fac.dispose();
                        }
                     }
                     else
                     {
                        _loc7_ = 0;
                        while(_loc7_ < _loc3_.length)
                        {
                           dispose(_loc3_[_loc7_]);
                           _loc7_++;
                        }
                     }
                  }
               }
            }
            delete _resourceRole[_loc5_];
         }
      }
      
      public function removeM() : void
      {
         var _loc6_:* = undefined;
         var _loc1_:Object = null;
         var _loc7_:int = 0;
         for(var _loc5_ in _resource)
         {
            _loc6_ = _resource[_loc5_];
            for(var _loc2_ in _loc6_)
            {
               _loc1_ = _loc6_[_loc2_];
               if(_loc2_ == "ac" || _loc2_ == "ef")
               {
                  for each(var _loc4_ in _loc1_)
                  {
                     dispose(_loc4_);
                  }
               }
               else
               {
                  for each(var _loc3_ in _loc1_)
                  {
                     if(_loc3_ && _loc3_.hasOwnProperty("length"))
                     {
                        _loc7_ = 0;
                        while(_loc7_ < _loc3_.length)
                        {
                           dispose(_loc3_[_loc7_]);
                           _loc7_++;
                        }
                     }
                  }
               }
            }
            _loc6_.deleted = true;
            delete _resource[_loc5_];
            delete _resourceClass[_loc5_];
            delete _resourceMC[_loc5_];
         }
      }
      
      public function disposeMonster(param1:int) : void
      {
         var _loc7_:* = undefined;
         var _loc2_:Object = null;
         var _loc8_:int = 0;
         for(var _loc6_ in _resource)
         {
            if(_loc6_ == param1.toString() || param1 == -1)
            {
               if(!UserModelManager.getIns().isRoleAndMonster(int(_loc6_)))
               {
                  _loc7_ = _resource[_loc6_];
                  for(var _loc3_ in _loc7_)
                  {
                     _loc2_ = _loc7_[_loc3_];
                     if(_loc3_ == "ac" || _loc3_ == "ef")
                     {
                        for each(var _loc5_ in _loc2_)
                        {
                           dispose(_loc5_);
                        }
                     }
                     else
                     {
                        for each(var _loc4_ in _loc2_)
                        {
                           if(_loc4_)
                           {
                              _loc8_ = 0;
                              while(_loc8_ < _loc4_.length)
                              {
                                 dispose(_loc4_[_loc8_]);
                                 _loc8_++;
                              }
                           }
                        }
                     }
                  }
                  _loc7_.deleted = true;
                  if(_resource[_loc6_]["armature"])
                  {
                     DragonResourceManager.getIns().dispose(_resource[_loc6_]["armature"]);
                  }
                  delete _resource[_loc6_];
               }
            }
         }
      }
      
      private function replace(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<Texture> = param1 as Vector.<Texture>;
         if(!_loc2_)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc2_[_loc3_].bd = BitmapUtils.EMPTY;
            _loc3_++;
         }
      }
      
      private function dispose(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<Texture> = param1 as Vector.<Texture>;
         if(!_loc2_)
         {
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc2_[_loc3_].bd.dispose();
            _loc3_++;
         }
         _loc2_.length = 0;
      }
      
      public function getMcByCharId(param1:int, param2:String) : MovieClip
      {
         return _resourceMC[param1][param2];
      }
      
      public function setMcByCharId(param1:int, param2:String, param3:MovieClip) : void
      {
         _resourceMC[param1][param2] = param3;
      }
      
      public function destroyByPkBoss(param1:String) : void
      {
         var _loc7_:* = undefined;
         var _loc2_:Object = null;
         var _loc8_:int = 0;
         removeM();
         for(var _loc6_ in _resourceRole)
         {
            if(_loc6_ != param1)
            {
               _loc7_ = _resourceRole[_loc6_];
               for(var _loc3_ in _loc7_)
               {
                  _loc2_ = _loc7_[_loc3_];
                  if(_loc3_ == "ac" || _loc3_ == "ef")
                  {
                     for each(var _loc5_ in _loc2_)
                     {
                        dispose(_loc5_);
                     }
                  }
                  else
                  {
                     for each(var _loc4_ in _loc2_)
                     {
                        _loc8_ = 0;
                        while(_loc8_ < _loc4_.length)
                        {
                           dispose(_loc4_[_loc8_]);
                           _loc8_++;
                        }
                     }
                  }
               }
               delete _resourceRole[_loc6_];
            }
         }
      }
      
      public function destroy2() : void
      {
         var _loc14_:String = null;
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc7_:* = undefined;
         var _loc1_:Object = null;
         var _loc5_:Object = null;
         _loc7_ = undefined;
         _loc1_ = null;
         var _loc8_:int = 0;
         var _loc13_:String = UserModelManager.getIns().getCurretPlayerInfo().userId + "_" + UserModelManager.getIns().playerUserVo1.charID;
         var _loc11_:String = UserModelManager.getIns().getCurretPlayerInfo().userId + "_" + (UserModelManager.getIns().playerUserVo1.charID + 5);
         var _loc12_:String = UserModelManager.getIns().getCurretPlayerInfo().userId + "_" + (UserModelManager.getIns().playerUserVo1.charID + 10);
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc14_ = UserModelManager.getIns().getCurretPlayerInfo().userId + "_" + UserModelManager.getIns().playerUserVo2.charID;
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().userId + "_" + (UserModelManager.getIns().playerUserVo2.charID + 5);
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().userId + "_" + (UserModelManager.getIns().playerUserVo2.charID + 10);
         }
         for(var _loc6_ in _resourceRole)
         {
            if(!(_loc6_ == _loc13_ || _loc6_ == _loc14_ || _loc6_ == _loc11_ || _loc6_ == _loc2_ || _loc6_ == _loc12_ || _loc6_ == _loc4_))
            {
               _loc7_ = _resourceRole[_loc6_];
               for(var _loc9_ in _loc7_)
               {
                  _loc1_ = _loc7_[_loc9_];
                  if(_loc9_ == "ac")
                  {
                     for(var _loc10_ in _loc1_)
                     {
                        if(_loc10_ == "idle" || _loc10_ == "walk")
                        {
                           _loc5_ = _loc1_[_loc10_];
                           dispose(_loc5_);
                        }
                     }
                  }
               }
               delete _resourceRole[_loc6_];
            }
         }
         _loc13_ = UserModelManager.getIns().playerUserVo1.charID.toString();
         _loc11_ = UserModelManager.getIns().playerUserVo1.charID + 5 + "";
         _loc12_ = UserModelManager.getIns().playerUserVo1.charID + 10 + "";
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc14_ = "" + UserModelManager.getIns().playerUserVo2.charID;
            _loc2_ = UserModelManager.getIns().playerUserVo2.charID + 5 + "";
            _loc4_ = UserModelManager.getIns().playerUserVo2.charID + 10 + "";
         }
         for(_loc6_ in _resource)
         {
            if(!(_loc6_ == _loc13_ || _loc6_ == _loc14_ || _loc6_ == _loc11_ || _loc6_ == _loc2_ || _loc6_ == _loc12_ || _loc6_ == _loc4_))
            {
               if(UserModelManager.getIns().isRole(int(_loc6_)))
               {
                  _loc7_ = _resource[_loc6_];
                  for(_loc9_ in _loc7_)
                  {
                     _loc1_ = _loc7_[_loc9_];
                     if(_loc9_ == "ac" || _loc9_ == "ef")
                     {
                        for each(_loc5_ in _loc1_)
                        {
                           dispose(_loc5_);
                        }
                     }
                     else
                     {
                        for each(var _loc3_ in _loc1_)
                        {
                           _loc3_ ||= [];
                           _loc8_ = 0;
                           while(_loc8_ < _loc3_.length)
                           {
                              dispose(_loc3_[_loc8_]);
                              _loc8_++;
                           }
                        }
                     }
                  }
                  delete _resource[_loc6_];
               }
            }
         }
      }
      
      public function wear(param1:Armature, param2:Object, param3:UserVO, param4:Entity, param5:WearComponent = null) : void
      {
         var _loc9_:String = null;
         var _loc15_:String = null;
         var _loc14_:int = 0;
         var _loc10_:ResourceVO = null;
         var _loc19_:Boolean = false;
         var _loc7_:FashionVo = null;
         _loc7_ = null;
         var _loc11_:int = 0;
         var _loc6_:Bone = null;
         var _loc12_:* = null;
         var _loc18_:String = "";
         if(UserModelManager.isProfession2(param3.charID))
         {
            _loc18_ = "Two";
         }
         param3.fashions = [];
         var _loc20_:int = -1;
         var _loc16_:int = 1;
         if(param2 && param2.armor)
         {
            _loc20_ = int(param2.armor.id);
            _loc14_ = ItemVoManager.getIns().getEquipmentVoById(_loc20_).resourceId;
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc14_);
            _loc16_ = _loc10_.frame;
            _loc15_ = _loc10_.getfashionUrl(param3.charID);
         }
         if(param2 && param2.suit && param3.getShowFashioin())
         {
            _loc20_ = int(param2.suit.id);
            _loc14_ = ItemVoManager.getIns().getFashionVoById(_loc20_).resourceId;
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc14_);
            _loc16_ = _loc10_.frame;
            _loc19_ = true;
            _loc15_ = _loc10_.getfashionUrl(param3.charID);
         }
         if(param3.equipments["wardRobeArmor" + _loc18_] && param3.equipments["wardRobeArmor" + _loc18_] > 0)
         {
            _loc20_ = int(param3.equipments["wardRobeArmor" + _loc18_]);
            _loc19_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc20_));
            if(_loc19_)
            {
               _loc14_ = ItemVoManager.getIns().getFashionVoById(_loc20_).resourceId;
            }
            else
            {
               _loc14_ = ItemVoManager.getIns().getEquipmentVoById(_loc20_).resourceId;
            }
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc14_);
            _loc16_ = _loc10_.frame;
            _loc15_ = _loc10_.getfashionUrl(param3.charID);
         }
         if(_loc19_)
         {
            _loc7_ = ItemVoManager.getIns().getFashionVoById(_loc20_);
            if(_loc7_ && _loc7_.originalFashionId)
            {
               param3.fashions.push(_loc7_);
            }
         }
         param3.currEqiups = [_loc16_,_loc20_];
         var _loc13_:int = -1;
         var _loc17_:int = 1;
         _loc19_ = false;
         if(param2 && param2.weapon)
         {
            _loc13_ = int(param2.weapon.id);
            _loc14_ = ItemVoManager.getIns().getEquipmentVoById(_loc13_).resourceId;
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc14_);
            _loc17_ = _loc10_.frame;
            _loc9_ = _loc10_.getfashionUrl(param3.charID);
         }
         else if(param2 && param2.weaponTwo)
         {
            _loc13_ = int(param2.weaponTwo.id);
            _loc14_ = ItemVoManager.getIns().getEquipmentVoById(_loc13_).resourceId;
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc14_);
            _loc17_ = _loc10_.frame;
            _loc9_ = _loc10_.getfashionUrl(param3.charID);
         }
         if(param2 && param2.fashionWeapon && param3.getShowFashioin())
         {
            _loc13_ = int(param2.fashionWeapon.id);
            _loc14_ = ItemVoManager.getIns().getFashionVoById(_loc13_).resourceId;
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc14_);
            _loc17_ = _loc10_.frame;
            _loc9_ = _loc10_.getfashionUrl(param3.charID);
            _loc19_ = true;
         }
         if(param3.equipments["wardRobeWeapon" + _loc18_] && param3.equipments["wardRobeWeapon" + _loc18_] > 0)
         {
            _loc13_ = int(param3.equipments["wardRobeWeapon" + _loc18_]);
            _loc19_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc13_));
            if(_loc19_)
            {
               _loc14_ = ItemVoManager.getIns().getFashionVoById(_loc13_).resourceId;
            }
            else
            {
               _loc14_ = ItemVoManager.getIns().getEquipmentVoById(_loc13_).resourceId;
            }
            _loc10_ = ResourceManager.getIns().getResourcesByID(_loc14_);
            _loc17_ = _loc10_.frame;
            _loc9_ = _loc10_.getfashionUrl(param3.charID);
         }
         if(_loc19_)
         {
            _loc7_ = ItemVoManager.getIns().getFashionVoById(_loc13_);
            if(_loc7_ && _loc7_.originalFashionId)
            {
               param3.fashions.push(_loc7_);
            }
         }
         SimpleTextLog.getIns().log2("wqId=" + _loc13_,"yfId=" + _loc20_,"wframe=" + _loc17_,"yframe=" + _loc16_);
         param3.currFashions = [_loc17_,_loc20_,_loc13_,_loc20_,_loc9_,_loc15_];
         param3.currEqiups.push(_loc17_,_loc13_);
         if(param4 && param4.wearComponent)
         {
            param4.wearComponent.reSet();
         }
         if(param5)
         {
            param5.reSet();
         }
         var _loc8_:Vector.<Bone> = param1.getBones();
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc6_ = _loc8_[_loc11_];
            if(_loc6_.childArmature)
            {
               if(_loc6_.name.indexOf("wq") > -1)
               {
                  if(_loc6_.childArmature.animation.hasAnimation(_loc17_ + ""))
                  {
                     _loc6_.childArmature.animation.gotoAndStop(_loc17_ + "",0);
                     _loc6_.childArmature.advanceTime(0);
                  }
               }
               else if(_loc6_.childArmature.animation.hasAnimation(_loc16_ + ""))
               {
                  _loc6_.childArmature.animation.gotoAndStop(_loc16_ + "",0);
                  _loc6_.childArmature.advanceTime(0);
               }
            }
            _loc11_++;
         }
         if(param4)
         {
            _loc12_ = param4.wearComponent;
         }
         else if(param5)
         {
            _loc12_ = param5;
         }
         if(!_loc12_)
         {
            _loc12_ = WearComponent.getComponent();
            if(param4)
            {
               param4.wearComponent = _loc12_;
            }
         }
         if(param3.charID == 20002 || param3.charID == 20007)
         {
            if(_loc17_ > 1 && _loc9_ == null)
            {
               if(_loc17_ == 38 || _loc17_ == 41 || _loc17_ == 43 || _loc17_ == 46)
               {
                  _loc17_--;
               }
               _loc9_ = "assets/man/20002/equip/y" + _loc17_;
               if(_loc17_ == 1 || _loc17_ == 2)
               {
                  _loc9_ += "V500";
               }
            }
            if(_loc16_ > 1 && _loc15_ == null)
            {
               if(_loc16_ == 38 || _loc16_ == 41 || _loc16_ == 43 || _loc16_ == 46)
               {
                  _loc16_--;
               }
               _loc15_ = "assets/man/20002/equip/y" + _loc16_;
               if(_loc16_ == 1 || _loc16_ == 2)
               {
                  _loc15_ += "V500";
               }
            }
         }
         _loc12_.init(param3,param1,_loc17_,_loc16_,_loc9_,_loc15_);
      }
      
      public function getEquipURLs(param1:UserVO) : Array
      {
         var _loc3_:String = null;
         var _loc8_:String = null;
         var _loc7_:int = 0;
         var _loc4_:ResourceVO = null;
         var _loc12_:Boolean = false;
         var _loc2_:FashionVo = null;
         var _loc14_:Object = param1.equipments;
         var _loc11_:String = "";
         if(UserModelManager.isProfession2(param1.charID))
         {
            _loc11_ = "Two";
         }
         param1.fashions = [];
         var _loc13_:int = -1;
         var _loc9_:int = 1;
         if(_loc14_ && _loc14_.armor)
         {
            _loc13_ = int(_loc14_.armor.id);
            _loc7_ = ItemVoManager.getIns().getEquipmentVoById(_loc13_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc7_);
            _loc9_ = _loc4_.frame;
            _loc8_ = _loc4_.getfashionUrl(param1.charID);
         }
         if(_loc14_ && _loc14_.suit && param1.getShowFashioin())
         {
            _loc13_ = int(_loc14_.suit.id);
            _loc7_ = ItemVoManager.getIns().getFashionVoById(_loc13_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc7_);
            _loc9_ = _loc4_.frame;
            _loc12_ = true;
            _loc8_ = _loc4_.getfashionUrl(param1.charID);
         }
         if(param1.equipments["wardRobeArmor" + _loc11_] && param1.equipments["wardRobeArmor" + _loc11_] > 0)
         {
            _loc13_ = int(param1.equipments["wardRobeArmor" + _loc11_]);
            _loc12_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc13_));
            if(_loc12_)
            {
               _loc7_ = ItemVoManager.getIns().getFashionVoById(_loc13_).resourceId;
            }
            else
            {
               _loc7_ = ItemVoManager.getIns().getEquipmentVoById(_loc13_).resourceId;
            }
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc7_);
            _loc9_ = _loc4_.frame;
            _loc8_ = _loc4_.getfashionUrl(param1.charID);
         }
         if(_loc12_)
         {
            _loc2_ = ItemVoManager.getIns().getFashionVoById(_loc13_);
            if(_loc2_ && _loc2_.originalFashionId)
            {
               param1.fashions.push(_loc2_);
            }
         }
         param1.currEqiups = [_loc9_,_loc13_];
         var _loc5_:int = -1;
         var _loc10_:int = 1;
         _loc12_ = false;
         if(_loc14_ && _loc14_.weapon)
         {
            _loc5_ = int(_loc14_.weapon.id);
            _loc7_ = ItemVoManager.getIns().getEquipmentVoById(_loc5_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc7_);
            _loc10_ = _loc4_.frame;
            _loc3_ = _loc4_.getfashionUrl(param1.charID);
         }
         else if(_loc14_ && _loc14_.weaponTwo)
         {
            _loc5_ = int(_loc14_.weaponTwo.id);
            _loc7_ = ItemVoManager.getIns().getEquipmentVoById(_loc5_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc7_);
            _loc10_ = _loc4_.frame;
            _loc3_ = _loc4_.getfashionUrl(param1.charID);
         }
         if(_loc14_ && _loc14_.fashionWeapon && param1.getShowFashioin())
         {
            _loc5_ = int(_loc14_.fashionWeapon.id);
            _loc7_ = ItemVoManager.getIns().getFashionVoById(_loc5_).resourceId;
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc7_);
            _loc10_ = _loc4_.frame;
            _loc3_ = _loc4_.getfashionUrl(param1.charID);
            _loc12_ = true;
         }
         if(param1.equipments["wardRobeWeapon" + _loc11_] && param1.equipments["wardRobeWeapon" + _loc11_] > 0)
         {
            _loc5_ = int(param1.equipments["wardRobeWeapon" + _loc11_]);
            _loc12_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc5_));
            if(_loc12_)
            {
               _loc7_ = ItemVoManager.getIns().getFashionVoById(_loc5_).resourceId;
            }
            else
            {
               _loc7_ = ItemVoManager.getIns().getEquipmentVoById(_loc5_).resourceId;
            }
            _loc4_ = ResourceManager.getIns().getResourcesByID(_loc7_);
            _loc10_ = _loc4_.frame;
            _loc3_ = _loc4_.getfashionUrl(param1.charID);
         }
         var _loc6_:Array = [];
         if(_loc3_)
         {
            _loc6_.push(_loc3_);
         }
         if(_loc8_)
         {
            _loc6_.push(_loc8_);
         }
         return _loc6_;
      }
   }
}

