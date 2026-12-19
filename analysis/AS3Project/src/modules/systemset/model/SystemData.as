package modules.systemset.model
{
   import devlocal.SessionStore;
   import models.managers.RecordNewManager;
   import models.vo.RequestVO;
   import modules.ApplicationFacade;
   
   public class SystemData
   {
      
      public static const NAME:String = "zmxy4data_";
      
      public static const V:String = "0.2";
      
      private var so:SessionStore;
      
      private var p1SkillSets:Array;
      
      private var p2SkillSets:Array;
      
      private var p1SkillTwoSets:Array;
      
      private var p2SkillTwoSets:Array;
      
      public function SystemData(param1:String)
      {
         super();
         so = SessionStore.getLocal(param1);
         if(so.data.vo == null)
         {
            so.data.vo = new SystemVo();
            try
            {
               so.flush();
            }
            catch(error:Error)
            {
               trace("err-->",error.message);
            }
         }
         if(so.data.noticeVer == null)
         {
            so.data.noticeVer = 0;
            try
            {
               so.flush();
            }
            catch(error:Error)
            {
               trace("err-->",error.message);
            }
         }
      }
      
      public function init() : void
      {
      }
      
      public function writeSo(param1:SystemVo) : void
      {
         RecordNewManager.getIns().writeSetData(JSON.stringify(param1.cloneToObject()));
      }
      
      public function setp1SkillKeys(param1:Array) : void
      {
         p1SkillSets = param1;
      }
      
      public function setp2SkillKeys(param1:Array) : void
      {
         p2SkillSets = param1;
      }
      
      public function writep1SkillKeysSo(param1:Array) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.setPlayerkeyBoard",{
            "keyBoard":param1,
            "pNum":1
         });
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         p1SkillSets = param1;
      }
      
      public function writep2SkillKeysSo(param1:Array) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.setPlayerkeyBoard",{
            "keyBoard":param1,
            "pNum":2
         });
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         p2SkillSets = param1;
      }
      
      public function readp1SkillKeysSo() : Array
      {
         return p1SkillSets;
      }
      
      public function readp2SkillKeysSo() : Array
      {
         return p2SkillSets;
      }
      
      public function setp1SkillTwoKeys(param1:Array) : void
      {
         p1SkillTwoSets = param1;
      }
      
      public function setp2SkillTwoKeys(param1:Array) : void
      {
         p2SkillTwoSets = param1;
      }
      
      public function writep1SkillTwoKeysSo(param1:Array) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.setPlayerkeyBoard",{
            "keyBoardTwo":param1,
            "pNum":1
         });
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         p1SkillTwoSets = param1;
      }
      
      public function writep2SkillTwoKeysSo(param1:Array) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.setPlayerkeyBoard",{
            "keyBoardTwo":param1,
            "pNum":2
         });
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         p2SkillTwoSets = param1;
      }
      
      public function readp1SkillTwoKeysSo() : Array
      {
         return p1SkillTwoSets;
      }
      
      public function readp2SkillTwoKeysSo() : Array
      {
         return p2SkillTwoSets;
      }
      
      public function writeNoticeVerSo(param1:Number) : void
      {
         so.data.noticeVer = param1;
         so.flush();
      }
      
      public function readSo() : SystemVo
      {
         var _loc2_:SystemVo = new SystemVo();
         var _loc1_:Object = RecordNewManager.getIns().readSetData();
         _loc2_.buildFromObject(_loc1_);
         return _loc2_;
      }
      
      public function readNoticeVerSo() : Number
      {
         return so.data.noticeVer;
      }
      
      public function writeActivityIds(param1:Array) : void
      {
         so.data.ActivityIds = param1;
      }
      
      public function writeGroupIds(param1:Array) : void
      {
         so.data.GroupIds = param1;
      }
      
      public function readActivityIds() : Array
      {
         if(so.data.ActivityIds)
         {
            return so.data.ActivityIds;
         }
         return [];
      }
      
      public function readGroupIds() : Array
      {
         if(so.data.GroupIds)
         {
            return so.data.GroupIds;
         }
         return [];
      }
      
      public function delSo() : void
      {
         so.data.vo = null;
         so.data.p1SkillKeys = null;
         so.data.p2SkillKeys = null;
         so.data.noticeVer = null;
         so.clear();
      }
   }
}

