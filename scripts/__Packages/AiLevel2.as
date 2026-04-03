class AiLevel2 extends Ai
{
   var lastTime;
   var messageState;
   var waveNum;
   var isDone = false;
   var finalPos = 250;
   var setTime = 120000;
   var startPos = 80;
   function AiLevel2()
   {
      super();
      this.messageState = 0;
   }
   function init(game, squad)
   {
      this.isDone = false;
      this.lastTime = 0;
      game.background.sun._y = this.startPos;
      var _loc3_ = 0;
      while(_loc3_ < 1)
      {
         squad.addSpartan();
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      while(_loc3_ < 2)
      {
         squad.getEnemyTeam().addMiner();
         _loc3_ = _loc3_ + 1;
      }
      _root.soundManager.playBackgroundMusic("fieldOfMemories");
      this.waveNum = 0;
      squad.getCastleHitArea()._x = squad.getCastleHitArea()._x + 1000;
   }
   function update(game, squad)
   {
      if(this.messageState == 0 && game.getGameTime() > 3000)
      {
         _root.attachMovie("tips2","tips",10000000);
         this.messageState = 1;
      }
      else if(this.messageState == 1 && game.getGameTime() > 11000)
      {
         this.messageState = 2;
         _root.tips.removeMovieClip();
      }
      game.background.sun._y = game.getGameTime() / this.setTime * (this.finalPos - this.startPos) + this.startPos;
      if(game.getGameTime() > this.setTime && squad.getNumberLiving() == 0)
      {
         game.finishLevel();
      }
      squad.setMode(this.ATTACK);
      var _loc3_;
      if(squad.getNumberLiving() == 0 && this.waveNum < 3)
      {
         _loc3_ = 0;
         while(_loc3_ < 2 + 1 * this.waveNum)
         {
            squad.addSpartan();
            _loc3_ = _loc3_ + 1;
         }
         this.waveNum = this.waveNum + 1;
      }
   }
}
