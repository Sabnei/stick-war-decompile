class AiLevel1 extends Ai
{
   var attackTipTime;
   var hasRemovedTipTime;
   var hasShownAttackTip;
   var hasShownSlowHelp;
   var lastTime;
   var messageState;
   var noHelp;
   function AiLevel1()
   {
      super();
      this.messageState = 0;
      this.hasShownAttackTip = false;
      this.hasRemovedTipTime = false;
      this.hasShownSlowHelp = false;
      this.noHelp = false;
   }
   function init(game, squad)
   {
      this.lastTime = 0;
      this.attackTipTime = game.getGameTime();
   }
   function update(game, squad)
   {
      if(this.messageState == 0)
      {
         _root.HUD.swordmanButton._visible = false;
         _root.HUD.attackDefenceMenu._visible = false;
      }
      if(this.messageState == 0 && game.getGameTime() > 1000)
      {
         _root.attachMovie("tips1","tips",10000000);
         _root.HUD.swordmanButton._visible = false;
         _root.HUD.attackDefenceMenu._visible = false;
         this.messageState = 1;
      }
      else if(this.messageState == 1 && squad.getEnemyTeam().getMenFromGroup(1).length >= 2)
      {
         this.messageState = 2;
         _root.tips.gotoAndStop(this.messageState);
      }
      else if(this.messageState == 2 && game.getCurrentCharacter() != undefined)
      {
         this.messageState = 3;
         this.lastTime = getTimer();
         _root.tips.gotoAndStop(this.messageState);
      }
      else if(this.messageState == 3 && getTimer() - this.lastTime > 10000)
      {
         this.messageState = 5;
         _root.tips.gotoAndStop(this.messageState);
         this.lastTime = getTimer();
      }
      else if(this.messageState == 4 && getTimer() - this.lastTime > 4000)
      {
         this.messageState = 5;
         _root.tips.gotoAndStop(this.messageState);
      }
      else if(this.messageState == 5 && game.getCurrentCharacter() == undefined)
      {
         this.messageState = 6;
         squad.getEnemyTeam().giveGold(500);
         _root.HUD.swordmanButton._visible = true;
         _root.tips.gotoAndStop(this.messageState);
      }
      else if(this.messageState == 6 && squad.getEnemyTeam().getMenFromGroup(3).length >= 2)
      {
         this.messageState = 7;
         _root.HUD.attackDefenceMenu._visible = true;
         _root.tips.gotoAndStop(this.messageState);
      }
      else if(this.messageState == 7 && squad.getEnemyTeam().getMode() == this.ATTACK)
      {
         this.messageState = 8;
         this.lastTime = game.getGameTime();
         _root.tips.gotoAndStop(this.messageState);
      }
      else if(this.messageState == 8 && game.getScreenX() != 0)
      {
         this.messageState = 9;
         this.lastTime = game.getGameTime();
         squad.addArcher();
         _root.tips.removeMovieClip();
      }
      else if(this.messageState == 12)
      {
         this.noHelp = true;
         _root.HUD.attackDefenceMenu._visible = true;
         _root.HUD.swordmanButton._visible = true;
         this.messageState = 9;
         this.lastTime = game.getGameTime();
         squad.addArcher();
         squad.getEnemyTeam().giveGold(500);
         _root.tips.removeMovieClip();
      }
      if(this.noHelp == false)
      {
         if(this.messageState == 9 && game.getScreenX() < -1200 && (!this.hasShownAttackTip || game.getGameTime() - this.attackTipTime < 4000))
         {
            game.setScreenX(-1450);
            if(!this.hasShownAttackTip)
            {
               _root.attachMovie("tips7","tips",10000000);
               this.attackTipTime = game.getGameTime();
               this.hasShownAttackTip = true;
            }
         }
         if(!this.hasRemovedTipTime && this.hasShownAttackTip && game.getGameTime() - this.attackTipTime > 4000)
         {
            _root.tips.removeMovieClip();
            game.setScreenX(-1200);
            this.hasRemovedTipTime = true;
         }
         if(!this.hasShownSlowHelp && this.hasRemovedTipTime && this.messageState == 9 && this.hasShownAttackTip && game.getGameTime() - this.attackTipTime > 10000)
         {
            _root.attachMovie("tips8","tips",10000000);
            this.hasShownSlowHelp = true;
         }
         if(this.hasShownSlowHelp && game.getGameTime() - this.attackTipTime > 17000)
         {
            if(_root.tips != undefined)
            {
               _root.tips.removeMovieClip();
            }
         }
      }
      this.createMiners(squad,3);
      if(this.messageState != 9)
      {
         _root.game.setScreenX(0);
      }
      else
      {
         if(!this.garrisionIfLosing(squad))
         {
            squad.setMode(this.ATTACK);
         }
         if(game.getGameTime() - this.lastTime > 20000)
         {
            if(_root.campaignData.difficultyLevel == 3)
            {
               squad.addArcherInQueue();
            }
            while(this.getSquadMilitary(squad) == 0)
            {
               squad.addArcher();
            }
            this.lastTime = game.getGameTime();
         }
      }
   }
}
