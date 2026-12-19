package modules.panTao.model
{
   import models.proxys.RequestProxy;
   import models.vo.module.PanTaoHelpVo;
   import modules.utils.Unify;
   
   public class PanTaoProxy extends RequestProxy
   {
      
      public static const NAME:String = "PanTaoProxy";
      
      private static var _panTao1:PanTaoHelpVo;
      
      private static var _panTao2:PanTaoHelpVo;
      
      public function PanTaoProxy(param1:String = null, param2:Object = null)
      {
         super("PanTaoProxy",param2);
      }
      
      public static function get panTao1() : PanTaoHelpVo
      {
         if(!_panTao1)
         {
            _panTao1 = Unify.vo(1,"PanTaoHelp.xml");
         }
         return _panTao1;
      }
      
      public static function get panTao2() : PanTaoHelpVo
      {
         if(!_panTao2)
         {
            _panTao2 = Unify.vo(2,"PanTaoHelp.xml");
         }
         return _panTao2;
      }
   }
}

