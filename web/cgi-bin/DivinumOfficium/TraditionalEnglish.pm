package TraditionalEnglish;
use strict;
use warnings;
use utf8;
use Exporter 'import';
our @EXPORT_OK = qw(convert_traditional_english);
my @PHRASES = (
  [qr{\bGod,\s*Thy God,\s*has anointed you with the oil of gladness\b}i, 'God, Thy God, hath anointed Thee with the oil of gladness'],
  [qr{\bThat You came on earth for me\b}i, 'That Thou camest on earth for me'],
  [qr{\bYou, awarding pains condign\b}i, 'Thou, awarding pains condign'],
  [qr{\bYou, O awe-inspiring Lord\b}i, 'Thou, O awe-inspiring Lord'],
  [qr{And with your spirit}i, 'And with thy spirit'],
  [qr{The Lord be with you}i, 'The Lord be with thee'],
  [qr{We beseech you}i, 'We beseech thee'],
  [qr{We give you thanks}i, 'We give thee thanks'],
  [qr{We adore you}i, 'We adore thee'],
  [qr{We praise you}i, 'We praise thee'],
  [qr{We bless you}i, 'We bless thee'],
  [qr{We glorify you}i, 'We glorify thee'],
  [qr{We worship you}i, 'We worship thee'],
  [qr{May the Lord accept your sacrifice}i, 'May the Lord accept thy sacrifice'],
  [qr{Your only Son}i, 'Thine only Son'],
  [qr{Your kingdom}i, 'Thy kingdom'],
  [qr{Your will be done}i, 'Thy will be done'],
  [qr{Your beloved Son}i, 'Thy beloved Son'],
  [qr{Your mercy}i, 'Thy mercy'],
  [qr{Your glory}i, 'Thy glory'],
  [qr{Your name}i, 'Thy name'],
  [qr{Your grace}i, 'Thy grace'],
  [qr{Your servant}i, 'Thy servant'],
  [qr{Your people}i, 'Thy people'],
  [qr{Who lives and reigns forever}i, 'Who liveth and reigneth forever'],
  [qr{Who lives and reigns for ever}i, 'Who liveth and reigneth for ever'],
  [qr{Who lives and reigns}i, 'Who liveth and reigneth'],
  [qr{\bthose whom You refresh\b}i, 'those whom Thou refreshest'],
  [qr{\bthose whom You grant to share\b}i, 'those whom Thou grantest to share'],
  [qr{\bwhom You foreknow\b}i, 'whom Thou foreknowest'],
  [qr{\bas You grant us\b}i, 'as Thou grantest us'],
  [qr{\bwhatever You grant\b}i, 'whatever Thou grantest'],
  [qr{\bwhy are You asleep\b}i, 'why art Thou asleep'],
  [qr{\bwhy do You hide\b}i, 'why dost Thou hide'],
  [qr{\bworthy of You\b}i, 'worthy of Thee'],
  [qr{\bwe humbly beseech You\b}i, 'we humbly beseech Thee'],
  [qr{\bwe humbly pray You\b}i, 'we humbly pray Thee'],
  [qr{\bthe Lord will cover you\b}i, 'the Lord will cover thee'],
  [qr{\bGod has blessed you forever\b}i, 'God has blessed thee forever'],
  [qr{\bI will extol Thou\b}i, 'I will extol Thee'],
  [qr{\bThee drew me clear\b}i, 'Thou drewest me clear'],
  [qr{\bYou healed me\b}i, 'Thou healedst me'],
  [qr{\bBlessed are you among women\b}i, 'Blessed art thou among women'],
  [qr{\bWe humbly beseech You\b}i, 'We humbly beseech Thee'],
  [qr{\bwe humbly beseech You,\s*almighty God\b}i, 'we humbly beseech Thee, almighty God'],
  [qr{\bbeseech You,\s*almighty God\b}i, 'beseech Thee, almighty God'],
  [qr{\bwhy stand you looking up to heaven\b}i, 'why stand ye looking up to heaven'],
  [qr{\bThis Jesus who is taken up from Thee into heaven,\s*shall so come,\s*as Thou hast seen him going into heaven\b}i, 'This Jesus who is taken up from you into heaven, shall so come, as ye have seen him going into heaven'],
  [qr{\bthat You take them out of the world\b}i, 'that Thou take them out of the world'],
  [qr{\bthat You keep them from evil\b}i, 'that Thou keep them from evil'],
  [qr{\bStay you here with the ass\b}i, 'Stay ye here with the ass'],
  [qr{\bThou wilt do wickedly\b}i, 'ye will do wickedly'],
  [qr{\bbeseech You to hallow this sacrificial offering\b}i, 'beseech Thee to hallow this sacrificial offering'],
  [qr{\bfor Thee never fail to guide\b}i, 'for Thou never failest to guide'],
  [qr{\bThey trust in Thou Who cherish\b}i, 'They trust in Thee Who cherish'],
  [qr{\bfor Thee forsake not those who seek You\b}i, 'for Thou forsakest not those who seek Thee'],
  [qr{\bserving You undisturbed\b}i, 'serving Thee undisturbed'],
  [qr{\bThou Who have prepared\b}i, 'Thou Who hast prepared'],
  [qr{\bloving You in and above all things\b}i, 'loving Thee in and above all things'],
  [qr{\bTo Thou, O Lord\b}i, 'To Thee, O Lord'],
  [qr{\bif You heed me not\b}i, 'if Thou heedest me not'],
  [qr{\bthat it may please You\b}i, 'that it may please Thee'],
  [qr{\boffered You by Thy devoted servants\b}i, 'offered Thee by Thy devoted servants'],
  [qr{\bThou Who have given us\b}i, 'Thou Who hast given us'],
  [qr{\bLowly people You save\b}i, 'Lowly people Thou savest'],
  [qr{\bhaughty eyes You bring low\b}i, 'haughty eyes Thou bringest low'],
  [qr{\bexcept Thou, O Lord\b}i, 'except Thee, O Lord'],
  [qr{\bWe pray You, almighty God\b}i, 'We pray Thee, almighty God'],
  [qr{\bHe will support you\b}i, 'He will support thee'],
  [qr{\bYou know when I sit\b}i, 'Thou knowest when I sit'],
  [qr{\bwhich You mercifully enlightened\b}i, 'which Thou mercifully enlightenedst'],
  [qr{\bthose who humbly entreat You\b}i, 'those who humbly entreat Thee'],
  [qr{\bwhat pleases You\b}i, 'what pleaseth Thee'],
  [qr{\bwhom You willed to be the mother\b}i, 'whom Thou willedst to be the mother'],
  [qr{\bYou manifest Thy power\b}i, 'Thou manifestest Thy power'],
  [qr{\bwhom You constantly restore\b}i, 'whom Thou constantly restorest'],
  [qr{\bWe beseech You, O almighty God\b}i, 'We beseech Thee, O almighty God'],
  [qr{\bbetween you and the Woman\b}i, 'between thee and the Woman'],
  [qr{\bYou crowned him with glory\b}i, 'Thou crownedst him with glory'],
  [qr{\bthose who ask You\b}i, 'those who ask Thee'],
  [qr{\bWhy, O God, have You cast us off\b}i, 'Why, O God, hast Thou cast us off'],
  [qr{\bwhat You command\b}i, 'what Thou commandest'],
  [qr{\bwithout You\b}i, 'without Thee'],
  [qr{\bas You continually gladden us\b}i, 'as Thou continually gladdenest us'],
  [qr{\bso may You ever protect us\b}i, 'so mayest Thou ever protect us'],
  [qr{\bwithout You, we cannot please You\b}i, 'without Thee, we cannot please Thee'],
  [qr{\bYou preserve me\b}i, 'Thou preservest me'],
  [qr{\bYou raise Thy hand\b}i, 'Thou raisest Thy hand'],
  [qr{\bYou know me\b}i, 'Thou knowest me'],
  [qr{\bI have begotten You\b}i, 'I have begotten Thee'],
  [qr{\bin commemoration of You\b}i, 'in commemoration of Thee'],
  [qr{\bwhom You grant joyful participation\b}i, 'whom Thou grantest joyful participation'],
  [qr{\bwhich You once promised to Abraham\b}i, 'which Thou once promisedst to Abraham'],
  [qr{\bupon whom You conferred the merits\b}i, 'upon whom Thou conferredst the merits'],
  [qr{\bto whom You gave the grace of believing\b}i, 'to whom Thou gavest the grace of believing'],
  [qr{\bTo You I lift up my soul\b}i, 'To Thee I lift up my soul'],
  [qr{\bNo one who waits for Thou\b}i, 'No one who waits for Thee'],
  [qr{\bWill You not, O God\b}i, 'Wilt Thou not, O God'],
  [qr{\bGlorious things are said of you, O Mary\b}i, 'Glorious things are said of thee, O Mary'],
  [qr{\bYou kept immaculate the conception\b}i, 'Thou keptest immaculate the conception'],
  [qr{\bWe entreat You, merciful Lord\b}i, 'We entreat Thee, merciful Lord'],
  [qr{\bI will give You the nations\b}i, 'I will give Thee the nations'],
  [qr{\bmay be made worthy to attain what You promise\b}i, 'may be made worthy to attain what Thou promisest'],
  [qr{\bthose whom You firmly establish\b}i, 'those whom Thou firmly establishest'],
  [qr{\bYou gave the grace of believing\b}i, 'Thou gavest the grace of believing'],
  [qr{\bThey trust in Thou Who cherish Thy name\b}i, 'They trust in Thee Who cherish Thy name'],
  [qr{\bfor Thee forsake not those who seek You\b}i, 'for Thou forsakest not those who seek Thee'],
  [qr{\bpraising You\b}i, 'praising Thee'],
  [qr{\bYou delivered Thy people\b}i, 'Thou deliveredst Thy people'],
  [qr{\bcommand about you, that they may guard you\b}i, 'command about thee, that they may guard thee'],
  [qr{\bshall bear you up\b}i, 'shall bear thee up'],
  [qr{\blest you dash Thy foot\b}i, 'lest thou dash thy foot'],
  [qr{\bHe will rescue you\b}i, 'He will rescue thee'],
  [qr{\bHe will cover you\b}i, 'He will cover thee'],
  [qr{\bnear you it shall not come\b}i, 'near thee it shall not come'],
  [qr{\bas You favor Thy people\b}i, 'as Thou favourest Thy people'],
  [qr{\bYou exalt me\b}i, 'Thou exaltest me'],
  [qr{\bcome to meet You\b}i, 'come to meet Thee'],
  [qr{\bYou give them their food\b}i, 'Thou givest them their food'],
  [qr{\bYou open Thy hand\b}i, 'Thou openest Thy hand'],
  [qr{\bwhom You willed to designate shepherd\b}i, 'whom Thou willedst to designate shepherd'],
  [qr{\bwhom You willed to be shepherd\b}i, 'whom Thou willedst to be shepherd'],
  [qr{\bwhom You willed to rule over Thy Church\b}i, 'whom Thou willedst to rule over Thy Church'],
  [qr{\bYou mercifully offered Thyself\b}i, 'Thou mercifully offeredst Thyself'],
  [qr{\bAfter childbirth you remained a pure virgin\b}i, 'After childbirth Thou remainedst a pure virgin'],
  [qr{\bshall bear you a son\b}i, 'shall bear thee a son'],
  [qr{\bBefore I formed you in the womb, I knew you\b}i, 'Before I formed thee in the womb, I knew thee'],
  [qr{\band before Thou wast born, I dedicated you\b}i, 'and before Thou wast born, I dedicated thee'],
  [qr{\bpossess you the kingdom\b}i, 'possess ye the kingdom'],
  [qr{\bseek, and Thou shalt find\b}i, 'seek, and ye shall find'],
  [qr{\bThou mayest also be glad with exceeding joy\b}i, 'ye may also be glad with exceeding joy'],
  [qr{\bDo you not believe that I am in the Father and the Father in Me\b}i, 'Dost thou not believe that I am in the Father and the Father in Me'],
  [qr{\bcommand about you, that they guard you\b}i, 'command about thee, that they guard thee'],
  [qr{\bleast you dash Thy foot against a stone\b}i, 'lest thou dash thy foot against a stone'],
  [qr{\blest you dash Thy foot against a stone\b}i, 'lest thou dash thy foot against a stone'],
  [qr{\bYou, child, shall be called the prophet of the Most High\b}i, 'Thou, child, shalt be called the prophet of the Most High'],
  [qr{\bO Lord, You surround us\b}i, 'O Lord, Thou surroundest us'],
  [qr{\bwhom you solidly established upon the rock\b}i, 'whom Thou hast solidly established upon the rock'],
  [qr{\bas You enabled him\b}i, 'as Thou enabledst him'],
  [qr{\bYou willed to be the helper and father of orphans\b}i, 'Thou willedst to be the helper and father of orphans'],
  [qr{\bWhen you prayed with tears, and buried the dead, and left Thy dinner\b}i, 'When Thou prayedst with tears, and buriedst the dead, and leftest Thy dinner'],
  [qr{\bMaster, you handed over to me five talents\b}i, 'Master, Thou handedst over to me five talents'],
  [qr{\bI will set you over many\b}i, 'I will set thee over many'],
  [qr{\bplease You by their conduct\b}i, 'please Thee by their conduct'],
  [qr{\basked life of You\b}i, 'asked life of Thee'],
  [qr{\bplease You by these gifts\b}i, 'please Thee by these gifts'],
  [qr{\bin which you placed the source of all holiness\b}i, 'in which Thou placedst the source of all holiness'],
  [qr{\bThough You test my heart\b}i, 'Though Thou testest my heart'],
  [qr{\bThough You try me with fire\b}i, 'Though Thou triest me with fire'],
  [qr{\bmay please You by the intercession\b}i, 'may please Thee by the intercession'],
  [qr{\bwhom You transported from this world\b}i, 'whom Thou didst transport from this world'],
  [qr{\bburning with love of You\b}i, 'burning with love of Thee'],
  [qr{\band willed through her to ennoble Thy Church\b}i, 'and Thou willedst through her to ennoble Thy Church'],
  [qr{\bseek You, the only God\b}i, 'seek Thee, the only God'],
);
my @SCRIPTURAL_PLURALS = (
  [qr{\bThou wilt do wickedly\b}i, 'ye will do wickedly'],
  [qr{\bAnd Thou shalt know that I am the Lord\b}i, 'And ye shall know that I am the Lord'],
  [qr{\bupon Thee, and will cause flesh\b}i, 'upon you, and will cause flesh'],
  [qr{\bput my spirit in Thee\b}i, 'put my spirit in you'],
  [qr{\brest upon Thy own land\b}i, 'rest upon your own land'],
  [qr{\band Thou shalt live\b}i, 'and ye shall live'],
  [qr{\bAs often as Thou shalt eat this Bread and drink the cup, you proclaim\b}i, 'As often as ye shall eat this Bread and drink the cup, ye proclaim'],
  [qr{\byou peoples\b}i, 'ye peoples'],
  [qr{\bExult, you just, in the Lord\b}i, 'Exult, ye just, in the Lord'],
  [qr{\ball things whatever you ask for in prayer\b}i, 'all things whatever ye ask for in prayer'],
  [qr{\bbelieve that Thou shalt receive\b}i, 'believe that ye shall receive'],
  [qr{\bit shall be done to Thee\b}i, 'it shall be done unto you'],
  [qr{\bI will send spirit into you, and Thou shalt live\b}i, 'I will send spirit into you, and ye shall live'],
  [qr{\bI will lay sinews upon Thee\b}i, 'I will lay sinews upon you'],
  [qr{\bI will give you spirit and Thou shalt live\b}i, 'I will give you spirit and ye shall live'],
  [qr{\bThou shalt know that I am the Lord, when I shall have opened Thy sepulchres\b}i, 'ye shall know that I am the Lord, when I shall have opened your sepulchres'],
  [qr{\bbrought you out of Thy graves\b}i, 'brought you out of your graves'],
  [qr{\bput my spirit in Thee, and Thou shalt live\b}i, 'put my spirit in you, and ye shall live'],
  [qr{\bmake you rest upon Thy own land\b}i, 'make you rest upon your own land'],
  [qr{\byou who have followed Me\b}i, 'ye who have followed Me'],
  [qr{\ball you who labor and are burdened\b}i, 'all ye who labour and are burdened'],
  [qr{\ball you who fear God\b}i, 'all ye who fear God'],
  [qr{\ball you who love the Lord\b}i, 'all ye who love the Lord'],
  [qr{\ball you who dwell in Jerusalem\b}i, 'all ye who dwell in Jerusalem'],
  [qr{\bYou who dwell in the shelter of the Most High\b}i, 'Ye who dwell in the shelter of the Most High'],
  [qr{\bYou who fear the Lord\b}i, 'Ye who fear the Lord'],
  [qr{\bYou who love the Lord\b}i, 'Ye who love the Lord'],
  [qr{\ball you who love her\b}i, 'all ye who love her'],
  [qr{\ball you on earth\b}i, 'all ye on earth'],
  [qr{\ball you His angels\b}i, 'all ye His angels'],
  [qr{\byou who have been in sorrow\b}i, 'ye who have been in sorrow'],
  [qr{\byou who have been in sorrow\b}i, 'ye who have been in sorrow'],
  [qr{\byou who have followed Me\b}i, 'ye who have followed Me'],
  [qr{\ball you on earth\b}i, 'all ye on earth'],
  [qr{\ball you His angels\b}i, 'all ye His angels'],
  [qr{\ball you lands\b}i, 'all ye lands'],
  [qr{\ball you His hosts\b}i, 'all ye His hosts'],
  [qr{\bthose who seek You\b}i, 'those who seek Thee'],
  [qr{\bgifts offered You\b}i, 'gifts offered Thee'],
  [qr{\bWe pray You\b}i, 'We pray Thee'],
  [qr{\bpray You, almighty God\b}i, 'pray Thee, almighty God'],
  [qr{\bbeseech You, O almighty God\b}i, 'beseech Thee, O almighty God'],
  [qr{\bO God, You who made\b}i, 'O God, Thou Who madest'],
  [qr{\bTo You I lift up my soul\b}i, 'To Thee I lift up my soul'],
  [qr{\bWe beseech You\b}i, 'We beseech Thee'],
  [qr{\bwithout Thee, we cannot please You\b}i, 'without Thee, we cannot please Thee'],
  [qr{\bO God, You manifest\b}i, 'O God, Thou manifestest'],
  [qr{\bmy enemies You raise Thy hand\b}i, 'my enemies Thou raisest Thy hand'],
  [qr{\bYou I lift up my soul\b}i, 'Thee I lift up my soul'],
  [qr{\bYou who made the holy Bishop Nicholas\b}i, 'Thou Who madest the holy Bishop Nicholas'],
  [qr{\ball you nations\b}i, 'all ye nations'],
  [qr{\bFear the Lord, you His holy ones\b}i, 'Fear the Lord, ye His holy ones'],
  [qr{\bYou refused not the wish of his lips\b}i, 'Thou refusedst not the wish of his lips'],
  [qr{\bthose who fear You\b}i, 'those who fear Thee'],
  [qr{\bof whom You took that flesh\b}i, 'of whom Thou tookest that flesh'],
  [qr{\bwhom You bestow great hope\b}i, 'whom Thou bestowest great hope'],
  [qr{\bTo You my heart speaks\b}i, 'To Thee my heart speaks'],
  [qr{\bYou my glance seeks\b}i, 'Thou my glance seekest'],
  [qr{\bWhy, O Lord, are You angry\b}i, 'Why, O Lord, art Thou angry'],
  [qr{\bto whom You swore\b}i, 'to whom Thou didst swear'],
  [qr{\bwhat You restore\b}i, 'what Thou restorest'],
  [qr{\bfor the love of Whom you shed Thy blood\b}i, 'for the love of Whom Thou shedst Thy blood'],
  [qr{\bwe ask You through the merits\b}i, 'we ask Thee through the merits'],
  [qr{\bcondemned you, woman\b}i, 'condemned thee, woman'],
  [qr{\bNeither will I condemn you\b}i, 'Neither will I condemn thee'],
  [qr{\bseek You with their whole heart\b}i, 'seek Thee with their whole heart'],
  [qr{\backnowledge You, the only true God\b}i, 'acknowledge Thee, the only true God'],
  [qr{\bentreat You, almighty God\b}i, 'entreat Thee, almighty God'],
  [qr{\bentreating You by the prayers\b}i, 'entreating Thee by the prayers'],
  [qr{\bthat You protect Thy gifts\b}i, 'that Thou protectest Thy gifts'],
  [qr{\bshall over-shadow you\b}i, 'shall over-shadow Thee'],
  [qr{\bagainst You, and have not obeyed Thy commandments\b}i, 'against Thee, and have not obeyed Thy commandments'],
  [qr{\bdispleases You\b}i, 'displeases Thee'],
  [qr{\bask of you to give\b}i, 'ask of Thee to give'],
  [qr{\bYou pay heed to the strengthening of their hearts\b}i, 'Thou payest heed to the strengthening of their hearts'],
  [qr{\bupon whom You bestow great hope in Thy forgiveness\b}i, 'upon whom Thou bestowest great hope in Thy forgiveness'],
  [qr{\bYou spread the table before me\b}i, 'Thou spreadest the table before me'],
  [qr{\bpay You a worthy service\b}i, 'pay Thee a worthy service'],
  [qr{\basked life of You\b}i, 'asked life of Thee'],
  [qr{\bmajesty and splendor You conferred upon him\b}i, 'majesty and splendor Thou conferredst upon him'],
  [qr{\bbeseech You, Lord\b}i, 'beseech Thee, Lord'],
  [qr{\bremembered you, O Sion\b}i, 'remembered thee, O Sion'],
  [qr{\bloving You above all things\b}i, 'loving Thee above all things'],
  [qr{\bhumbly praying You to accept them graciously\b}i, 'humbly praying Thee to accept them graciously'],
  [qr{\bfervent in loving You\b}i, 'fervent in loving Thee'],
  [qr{\bthe Church which you founded\b}i, 'the Church which Thou foundedst'],
  [qr{\bpetition You\b}i, 'petition Thee'],
  [qr{\bWe entreat You, merciful Lord\b}i, 'We entreat Thee, merciful Lord'],
  [qr{\bYou safeguard Thy gifts within us\b}i, 'Thou safeguardest Thy gifts within us'],
  [qr{\breach up, you ancient portals\b}i, 'reach up, ye ancient portals'],
  [qr{\bwith Thy counsel You guide me\b}i, 'with Thy counsel Thou guidest me'],
  [qr{\bthat you deign to rule, govern, and preserve us\b}i, 'that Thou deignest to rule, govern, and preserve us'],
  [qr{\bwhose desires and prayers you, O God, know beforehand\b}i, 'whose desires and prayers Thou, O God, knowest beforehand'],
  [qr{\bloving You in all and above all\b}i, 'loving Thee in all and above all'],
  [qr{\bNow You dismiss Thy servant\b}i, 'Now Thou dismissest Thy servant'],
  [qr{\bfor whom You mercifully offered Thyself\b}i, 'for whom Thou mercifully offeredst Thyself'],
  [qr{\bmay please You by their conduct\b}i, 'may please Thee by their conduct'],
  [qr{\bto whom You swore to give a land flowing with milk and honey\b}i, 'to whom Thou swarest to give a land flowing with milk and honey'],
  [qr{\bYou produce bread from the earth\b}i, 'Thou producest bread from the earth'],
  [qr{\bagainst You, and we have not obeyed Thy commandments\b}i, 'against Thee, and we have not obeyed Thy commandments'],
  [qr{\bcome, you nations\b}i, 'come, ye nations'],
  [qr{\ball you descendants of Jacob\b}i, 'all ye descendants of Jacob'],
  [qr{\ball you upright of heart\b}i, 'all ye upright of heart'],
  [qr{\bFairer in beauty are You than the sons of men\b}i, 'Fairer in beauty art Thou than the sons of men'],
  [qr{\bI will give you the keys of the kingdom of heaven\b}i, 'I will give thee the keys of the kingdom of heaven'],
  [qr{\brejoice, you just\b}i, 'rejoice, ye just'],
  [qr{\bAmen I say to you that you, who have left all things and followed Me\b}i, 'Amen I say to you that ye, who have left all things and followed Me'],
);
my @INDIVIDUAL_ADDRESS = (
  [qr{\bwhat do you ask\b}i, 'what dost thou ask'],
  [qr{\bdo you renounce\b}i, 'dost thou renounce'],
  [qr{\bdo you believe\b}i, 'dost thou believe'],
  [qr{\bwill you be baptized\b}i, 'wilt thou be baptized'],
  [qr{\bif then you desire\b}i, 'if then thou desirest'],
  [qr{\bi anoint you\b}i, 'I anoint thee'],
  [qr{\bi baptize you\b}i, 'I baptize thee'],
  [qr{\bupon your\b}i, 'upon thy'],
  [qr{\bi an(?:n)?oint you\b}i, 'I anoint thee'],
);
my @BATCH7_PLURAL_REPLACEMENTS = (
  [qr{\bBut Thou art a chosen generation\b}i, 'But ye are a chosen generation'],
  [qr{\bthat Thou mayest declare his virtues\b}i, 'that ye may declare his virtues'],
  [qr{\bDrop down dew, you heavens\b}i, 'Drop down dew, ye heavens'],
  [qr{\ball you His holy ones\b}i, 'all ye His holy ones'],
  [qr{\bIf (?:you|ye) be risen with Christ\b}i, 'If ye be risen with Christ'],
  [qr{\bPraise the Lord, (?:you|ye) children\b}i, 'Praise the Lord, ye children'],
  [qr{\bAll (?:you|ye) Angels of the Lord\b}i, 'All ye Angels of the Lord'],
  [qr{\ball you works of the Lord\b}i, 'all ye works of the Lord'],
  [qr{\bBless the Lord, all ye His angels, you mighty\b}i, 'Bless the Lord, all ye His angels, ye mighty'],
  [qr{\bAmen I say to Thou that you, who have left all things and followed Me\b}i, 'Amen I say to you that ye, who have left all things and followed Me'],
  [qr{\bAmen I say to you that you, who have left all things and followed Me\b}i, 'Amen I say to you that ye, who have left all things and followed Me'],
  [qr{\bUnless you become as little children, Thou shalt not enter\b}i, 'Unless ye become as little children, ye shall not enter'],
  [qr{\bUnless you become as little children\b}i, 'Unless ye become as little children'],
);
my @BATCH7_DIVINE_REPLACEMENTS = (
  [qr{\bupon whom You lavish confidence\b}i, 'upon whom Thou lavishest confidence'],
  [qr{\bbecause of You\b}i, 'because of Thee'],
  [qr{\bdirect the hearts of Thy servants towards You\b}i, 'direct the hearts of Thy servants towards Thee'],
  [qr{\bTo You my heart speaks\b}i, 'To Thee my heart speaks'],
);
my @PROTECTED_PHRASES = (
 qr{\bI will not leave you orphans\b}i,
 qr{\bDo this as often as you receive it,\s*in remembrance of Me\b}i,
 qr{\bfor you and for many\b}i,
 qr{\bfor you and for all\b}i,
 qr{\band you,\s+brothers\b}i,
 qr{\band you,\s+brethren\b}i,
 qr{\band you,\s+sisters\b}i,
 qr{\byou,\s+brothers\b}i,
 qr{\byou,\s+brethren\b}i,
 qr{\byou,\s+sisters\b}i,
 qr{\bpeace I leave you\b}i,
 qr{\bmy peace I give you\b}i,
 qr{\band you,\s+Father\b}i,
 qr{\bmy peace I give you\b}i,
 qr{\band said to them: Know you what I, Thy Lord and Master, have done to Thee\? I gave you an example, that you also may do likewise}i,
 qr{\bKnow you what I,.*?may do likewise}i,
 qr{\bKnow you what I\b}i,
 qr{\bKnow you what I,\s*Thy Lord and Master, have done to Thee\?}i,
 qr{\bI gave you an example\b}i,
 qr{\bthat you also may do likewise\b}i,
 qr{\bHe whom you seek is risen,\s*as He said\b}i,
 qr{\bYe men of Galilee,\s*why stand you looking up to heaven\b}i,
 qr{\bThis Jesus who is taken up from Thee into heaven,\s*shall so come,\s*as Thou hast seen him going into heaven\b}i,
 qr{\bI have commanded you\b}i,
 qr{\bwill cause flesh to grow over you\b}i,
 qr{\bwill cover you with skin\b}i,
 qr{\bI will give you spirit\b}i,
 qr{\bI will send spirit into you\b}i,
 qr{\bmake you rest upon Thy own land\b}i,
 qr{\bmake you rest upon your own land\b}i,
 qr{ball things shall be given you besides\b}i,
 qr{\ball things shall be given you besides\b}i,
 qr{\bI will gather you from all the foreign lands\b}i,
 qr{\bcleanse you from all Thine impurities\b}i,
 qr{\bgive you a new spirit\b}i,
 qr{\bpray that my Sacrifice and yours may be acceptable\b}i,
 qr{\bThe Lord be with you\b}i,
 qr{\bLift up your hearts\b}i,
 qr{\band Holy Ghost, bless you\b}i,
);
my @BATCH7_PLURAL_PHRASES = (
 qr{\bBut (?:Thou art|you are|ye are) a chosen generation.*?marvellous light: alleluia\.}i,
 qr{\bDrop down dew, (?:you|ye) heavens, from above\b}i,
 qr{\bFear the Lord, all (?:you|ye) His holy ones\b}i,
 qr{\bFor as many of you as have been baptized in Christ\b}i,
 qr{\bFor I judged not myself to know anything among you\b}i,
 qr{\bIf (?:you|ye) be risen with Christ\b}i,
 qr{\bPraise the Lord, (?:you|ye) children\b}i,
 qr{\bwho has called you to the heavenly kingdom\b}i,
 qr{\bI will tell you, all ye that fear God\b}i,
 qr{\bI will make you become fishers of men\b}i,
 qr{\bI will make you fishers of men\b}i,
 qr{\bI will gather you from every land.*?a new spirit\b}i,
 qr{\bAll (?:you|ye) Angels of the Lord\b}i,
 qr{\bAmen I say to (?:Thou|you) that (?:you|ye), who have left all things and followed Me\b}i,
 qr{\bBecause of my relatives and friends I will say, Peace be within you\b}i,
 qr{\bBless the Lord, all ye His angels, you mighty in strength\b}i,
 qr{\bBless the Lord, all (?:you|ye) works of the Lord\b}i,
 qr{\bFear the Lord, all (?:you|ye) His holy ones\b}i,
 qr{\bBe glad in the Lord, and rejoice, you just; exult, all you upright of heart\b}i,
 qr{\bUnless you become as little children\b}i,
);
my @OBJECT_EXCEPTIONS = (
 qr{\bknow\s+you\b}i,
 qr{\bbehold\s+you\b}i,
 qr{\bbore\s+you\b}i,
 qr{\boffer\s+you\b}i,
 qr{\bpresent\s+you\b}i,
 qr{\bcommend\s+you\b}i,
 qr{\bdedicate\s+you\b}i,
 qr{\bshow\s+you\b}i,
 qr{\bgrant\s+you\b}i,
 qr{\bsend\s+you\b}i,
 qr{\bbring\s+you\b}i,
 qr{\breveal\s+you\b}i,
 qr{\bproclaim\s+you\b}i,
 qr{\bdeclare\s+you\b}i,
 qr{\brestore\s+you\b}i,
 qr{\bdeliver\s+you\b}i,
 qr{\bforgive\s+you\b}i,
 qr{\bhear\s+you\b}i,
 qr{\btrust\s+you\b}i,
 qr{\bfollow\s+you\b}i,
 qr{\bserve\s+you\b}i,
 qr{\blove\s+you\b}i,
 qr{\bpraise\s+you\b}i,
 qr{\bbless\s+you\b}i,
 qr{\badore\s+you\b}i,
 qr{\bworship\s+you\b}i,
 qr{\binvoke\s+you\b}i,
 qr{\bimplore\s+you\b}i,
 qr{\bthank\s+you\b}i,
 qr{\btake to you\b}i,
);
my %AUXILIARIES = (
 'are' => 'art',
 'were' => 'wast',
 'have' => 'hast',
 'do' => 'dost',
 'does' => 'dost',
 'did' => 'didst',
 'will' => 'wilt',
 'shall' => 'shalt',
 'can' => 'canst',
 'could' => 'couldst',
 'would' => 'wouldst',
 'should' => 'shouldst',
 'may' => 'mayest',
 'might' => 'mightest',
 'open' => 'openest',
 'save' => 'savest',
 'put' => 'puttest',
 'fashion' => 'fashionest',
 'assign' => 'assignest',
 'teach' => 'teachest',
 'come' => 'comest',
 'give' => 'givest',
 'bear' => 'bearest',
 'dash' => 'dashest',
 'anoint' => 'anointest',
);
my %SUBJECT_VERB_FORMS = (
 'are' => 'Thou art',
 'were' => 'Thou wast',
 'have' => 'Thou hast',
 'do' => 'Thou dost',
 'does' => 'Thou dost',
 'did' => 'Thou didst',
 'will' => 'Thou wilt',
 'shall' => 'Thou shalt',
 'can' => 'Thou canst',
 'could' => 'Thou couldst',
 'would' => 'Thou wouldst',
 'should' => 'Thou shouldst',
 'may' => 'Thou mayest',
 'might' => 'Thou mightest',
 'love' => 'Thou lovest',
 'open' => 'Thou openest',
 'remain' => 'Thou remainest',
 'permit' => 'Thou permittest',
 'assign' => 'Thou assignest',
 'fashion' => 'Thou fashionest',
 'know' => 'Thou knowest',
 'see' => 'Thou seest',
 'give' => 'Thou givest',
 'come' => 'Thou comest',
 'make' => 'Thou makest',
 'keep' => 'Thou keepest',
 'take' => 'Thou takest',
 'seek' => 'Thou seekest',
 'hear' => 'Thou hearest',
 'call' => 'Thou callest',
 'grant' => 'Thou grantest',
 'show' => 'Thou showest',
 'save' => 'Thou savest',
 'bless' => 'Thou blessest',
 'create' => 'Thou createst',
 'watch' => 'Thou watchest',
 'command' => 'Thou commandest',
 'teach' => 'Thou teachest',
 'bear' => 'Thou bearest',
 'dash' => 'Thou dashest',
 'anoint' => 'Thou anointest',
 'guide' => 'Thou guidest',
 'answer' => 'Thou answerest',
 'dismiss' => 'Thou dismissest',
 'deign' => 'Thou deignest',
 'produce' => 'Thou producest',
 'choose' => 'Thou choosest',
 'try' => 'Thou triest',
 'willed' => 'Thou willedst',
 'went' => 'Thou wentest',
 'placed' => 'Thou placedst',
 'welcomed' => 'Thou welcomedst',
 'saved' => 'Thou savedst',
 'fashioned' => 'Thou fashionedst',
 'remained' => 'Thou remainedst',
 'gave' => 'Thou gavest',
 'created' => 'Thou createdst',
 'blessed' => 'Thou blessedst',
 'commanded' => 'Thou commandedst',
 'healed' => 'Thou healedst',
 'crowned' => 'Thou crownedst',
 'delivered' => 'Thou deliveredst',
 'granted' => 'Thou grantedst',
 'showed' => 'Thou showedst',
 'heard' => 'Thou heardst',
 'made' => 'Thou madest',
 'put' => 'Thou didst put',
 'refused' => 'Thou refusedst',
 'enriched' => 'Thou enrichedst',
 'brought' => 'Thou broughtest',
 'believed' => 'Thou believedst',
 'took' => 'Thou tookest',
 'swore' => 'Thou swarest',
 'restore' => 'Thou restorest',
 'bestow' => 'Thou bestowest',
 'shed' => 'Thou shedst',
 'protect' => 'Thou protectest',
 'seek' => 'Thou seekest',
);

sub _case_like {
 my ($orig,$replacement)=@_;
 return uc($replacement) if $orig eq uc($orig);
 return lc($replacement) if $orig eq lc($orig);
 return ucfirst(lc($replacement)) if substr($orig,0,1) eq uc(substr($orig,0,1));
 return $replacement;
}
sub _preserve_case {
 my ($orig,$replacement)=@_;
 my @source=($orig =~ /\b(you|your|yours|yourself)\b/gi);
 my $i=0;
 $replacement =~ s/\b(thou|thee|thy|thine|thyself)\b/$i < @source ? _case_like($source[$i++],lc($1)) : $1/gei;
 return $replacement;
}
sub _apply {
 my ($text,$rules,$mode)=@_;
 for my $rule (@$rules) {
  my ($pattern,$replacement)=@$rule;
  if ($mode eq 'pronoun') {$text =~ s/$pattern/_preserve_case($&, $replacement)/ge;}
  elsif ($mode eq 'case') {$text =~ s/$pattern/_case_like($&, $replacement)/ge;}
  else {$text =~ s/$pattern/$replacement/g;}
 }
 return $text;
}
sub _batch8 {
 my ($text)=@_;
 $text =~ s{\bFor I judged not myself to know anything among (?:Thee|Thou|you)\b}{For I judged not myself to know anything among you}gi;
 $text =~ s{\bbecause of (?:You|Thou|you)\b}{because of Thee}gi;
 $text =~ s{\bin dread of (?:Thou|You|you)\b}{in dread of Thee}gi;
 $text =~ s{\bthere is no God beside (?:You|you|Thou)\b}{there is no God beside Thee}gi;
 $text =~ s{\bI have chosen (?:Thee|you) from the world that (?:Thou shouldst|you should|ye should) go\b}{I have chosen you from the world that ye should go}gi;
 $text =~ s{\bthat Thy fruit should remain\b}{that your fruit should remain}gi;
 $text =~ s{\bI was sick and (?:Thou visitedst|you visited|Thou visited) Me\b}{I was sick and ye visited Me}gi;
 $text =~ s{\bI say to (?:Thee|Thou|you), as long as (?:Thou didst|you did) it\b}{I say to you, as long as ye did it}gi;
 $text =~ s{\b(?:Thou didst|you did) it for Me\b}{ye did it for Me}gi;
 $text =~ s{\bwhen (?:You|you|Thou) enlarge my heart\b}{when Thou enlargest my heart}gi;
 $text =~ s{\bUnless (?:you|Thou|ye) become as little children, (?:Thou shalt|you shall) not enter\b}{Unless ye become as little children, ye shall not enter}gi;
 $text =~ s{\bPraise the Lord, (?:you|ye) children\b}{Praise the Lord, ye children}gi;
 $text =~ s{\blest (?:you|Thou) perish from the just way\b}{lest ye perish from the just way}gi;
 $text =~ s{\bSon, why hast (?:Thou|you) done so to us\b}{Son, why hast Thou done so to us}gi;
 $text =~ s{\bIn sorrow (?:Thy|your) father and I have been seeking (?:You|Thee)\b}{In sorrow Thy father and I have been seeking Thee}gi;
 $text =~ s{\bHow is it that (?:you|Thou) sought Me\b}{How is it that ye sought Me}gi;
 $text =~ s{\bDid (?:you|Thou) not know that I must be about My Father}{Did ye not know that I must be about My Father}gi;
 $text =~ s{\bThe Holy Spirit will teach (?:Thee|you)\b}{The Holy Spirit will teach you}gi;
 $text =~ s{\bwhatever I have said to (?:Thee|you)\b}{whatever I have said to you}gi;
 $text =~ s{\bThe Spirit breaths where He will, and (?:you|Thou) hear His voice\b}{The Spirit breathes where He will, and thou hearest His voice}gi;
 $text =~ s{\bbut do not know whence He comes\b}{but thou knowest not whence He cometh}gi;
 $text =~ s{\bI will give (?:you|Thee) the keys of the kingdom of heaven\b}{I will give thee the keys of the kingdom of heaven}gi;
 $text =~ s{\bthat (?:you|Thou) deign to rule, govern, and preserve us\b}{that Thou deignest to rule, govern, and preserve us}gi;
 $text =~ s{\bWhat I tell (?:Thee|you) in darkness\b}{What I tell you in darkness}gi;
 $text =~ s{\band what (?:you|Thou) hear whispered\b}{and what ye hear whispered}gi;
 $text =~ s{\ball (?:you|ye) descendants of Jacob\b}{all ye descendants of Jacob}gi;
 $text =~ s{\b(?:You|Thou) ought to rejoice, my son, for (?:Thy|your) brother\b}{Thou oughtest to rejoice, my son, for thy brother}gi;
 $text =~ s{\bI have chosen you\s{2,}the world\b}{I have chosen you out of the world}gi;
 $text =~ s{\bthat (?:your|thy) fruit should remain\b}{that your fruit should remain}gi;
 $text =~ s{\ball (?:you|ye) descendants of Israel\b}{all ye descendants of Israel}gi;
 $text =~ s{\band after childbirth (?:you remained|thou remainedst)\b}{and after childbirth thou remainedst}gi;
 $text =~ s{\bJesus, whom (?:you|ye) seek\b}{Jesus, whom ye seek}gi;
 $text =~ s{\bseek, and (?:thou shalt|ye shall) find: knock, and it shall be opened to (?:thee|you)\b}{seek, and ye shall find: knock, and it shall be opened to you}gi;
 $text =~ s{\bBless the Lord, all ye His angels, (?:you|ye) mighty\b}{Bless the Lord, all ye His angels, ye mighty}gi;
 $text =~ s{\bBut if (?:you|thou|ye) partake of the sufferings of Christ\b}{But if ye partake of the sufferings of Christ}gi;
 $text =~ s{\b(?:thou mayest|ye may) also be glad with exceeding joy\b}{ye may also be glad with exceeding joy}gi;
 $text =~ s{\bBut (?:thou art|ye are) a chosen generation\b}{But ye are a chosen generation}gi;
 $text =~ s{\bthat (?:thou mayest|ye may) declare his virtues\b}{that ye may declare his virtues}gi;
 $text =~ s{\bIf (?:you|ye) be risen with Christ\b}{If ye be risen with Christ}gi;
 $text =~ s{\bPraise the Lord, (?:you|ye) children\b}{Praise the Lord, ye children}gi;
 $text =~ s{\bTo (?:You|Thee) my heart speaks\b}{To Thee my heart speaks}g;
 $text =~ s{\ball ye His angels, (?:you|ye) mighty\b}{all ye His angels, ye mighty}gi;
 $text =~ s{\b(?:thou art|ye are) a chosen generation\b}{ye are a chosen generation}gi;
 $text =~ s{\bIf (?:you|ye) be risen with Christ\b}{If ye be risen with Christ}gi;
 $text =~ s{\bPraise the Lord, (?:you|ye) children\b}{Praise the Lord, ye children}gi;
 $text =~ s{\bTo (?:You|Thee) my heart speaks\b}{To Thee my heart speaks}gi;
 return $text;
}
sub _batch12 { my ($text)=@_;
 $text =~ s{\bBut if (?:you|ye) partake of the sufferings of Christ\b}{But if ye partake of the sufferings of Christ}gi;
 $text =~ s{\bIf (?:you|ye) be risen with Christ\b}{If ye be risen with Christ}gi;
 $text =~ s{\bPraise the Lord, (?:you|ye) children\b}{Praise the Lord, ye children}gi;
 $text =~ s{\bTo (?:You|Thee) my heart speaks\b}{To Thee my heart speaks}gi;
 $text =~ s{\bBut (?:you are|thou art|ye are) a chosen generation\b}{But ye are a chosen generation}gi;
 $text =~ s{\bthat (?:you may|thou mayest|ye may) declare his virtues\b}{that ye may declare his virtues}gi;
 $text =~ s{\bYe men of Galilee, why stand (?:you|thou|ye) looking up to heaven\b}{Ye men of Galilee, why stand ye looking up to heaven}gi;
 $text =~ s{\bThis Jesus who is taken up from (?:thee|thou|you|ye) into heaven\b}{This Jesus who is taken up from you into heaven}gi;
 $text =~ s{\bas (?:thou hast|you have|ye have) seen him going into heaven\b}{as ye have seen him going into heaven}gi;
 $text =~ s{\bNow with Him (?:you|thou|ye) (?:reign|reignest) forever\b}{Now with Him ye reign forever}gi;
 $text =~ s{\bWhen I shall be sanctified in (?:thee|you)\b}{When I shall be sanctified in you}gi;
 $text =~ s{\bI will gather (?:thee|you) from every land\b}{I will gather you from every land}gi;
 $text =~ s{\bI will pour upon (?:thee|you) clean water\b}{I will pour upon you clean water}gi;
 $text =~ s{\bAfter childbirth,? (?:you|thou) still (?:remained|remainedst) an inviolate virgin\b}{After childbirth, thou still remainedst an inviolate virgin}gi;
 $text =~ s{\bI have chosen (?:you|thee) out of this world,? that (?:thou shouldst|ye should|you should) go\b}{I have chosen you out of this world, that ye should go}gi;
 $text =~ s{\bI have chosen (?:you|thee); that (?:thou shouldst|ye should|you should) go\b}{I have chosen you; that ye should go}gi;
 $text =~ s{\band (?:thy|your) fruit should remain\b}{and your fruit should remain}gi;
 $text =~ s{\bIf (?:thou art|you are|ye are) upbraided for the name of Christ, blessed will (?:you|thou|ye) be\b}{If ye are upbraided for the name of Christ, blessed will ye be}gi;
 $text =~ s{\bSpirit rest upon (?:thee|you)\b}{Spirit rest upon you}gi;
 $text =~ s{\b(?:You preserved|Thou preserved|Thou preservedst) me from among those going down into the pit\b}{Thou preservedst me from among those going down into the pit}gi;
 $text =~ s{\bWhen (?:you see|thou seest|ye see) this, thy heart will rejoice\b}{When thou seest this, thy heart will rejoice}gi;
 $text =~ s{\b(?:You indeed, O God, have|Thou indeed, O God, hast) accepted my vows\b}{Thou indeed, O God, hast accepted my vows}gi;
 $text =~ s{\bWhen thou wast young (?:you|thou) (?:girded|girdedst) thyself\b}{When thou wast young thou girdedst thyself}gi;
 $text =~ s{\banother will gird (?:you|thee), and lead (?:you|thee)\b}{another will gird thee, and lead thee}gi;
 $text =~ s{\bSimon, son of John, (?:do you|dost thou|do thou) love Me more than these do\?}{Simon, son of John, dost thou love Me more than these do?}gi;
 $text =~ s{\bYou sustain me\b}{Thou sustainest me}g;
 $text =~ s{\bdo You stand aloof\b}{dost Thou stand aloof}g;
 $text =~ s{\bYou are just, O Lord\b}{Thou art just, O Lord}gi;
 $text =~ s{\bYou have mercy on all, O Lord\b}{Thou hast mercy on all, O Lord}gi;
 $text =~ s{\bYou have redeemed us, O Lord\b}{Thou hast redeemed us, O Lord}gi;
 $text =~ s{\bYou, O Lord, are near\b}{Thou, O Lord, art near}gi;
 $text =~ s{\bYour lightening illumined the world\b}{Thy lightening illumined the world}gi;
 return $text;
}

sub convert_traditional_english {
 my ($text)=@_;
 return undef unless defined $text;
 my %saved; my $counter=0;
 $text=_apply($text,\@BATCH7_PLURAL_REPLACEMENTS,'plain');
 $text=_apply($text,\@BATCH7_DIVINE_REPLACEMENTS,'pronoun');
 for my $pattern (@PROTECTED_PHRASES,@BATCH7_PLURAL_PHRASES) {
  $text =~ s/$pattern/my $token="DOEPUBPROTECTED".($counter++)."TOKEN"; $saved{$token}=$&; $token/ge;
 }
 $text=_apply($text,\@PHRASES,'pronoun');
 $text=_apply($text,\@SCRIPTURAL_PLURALS,'pronoun');
 $text=_apply($text,\@INDIVIDUAL_ADDRESS,'case');
 $text =~ s/\bYou(\s+)Who\b/Thou${1}Who/g;
 $text =~ s/\byou(\s+)that\b/_case_like(substr($&,0,3),'thou').$1.'that'/gei;
 $text =~ s/\byou,\s+o\s+lord\b/Thou, O Lord/gi;
 $text =~ s/\byou(\s+)alone\b/_case_like(substr($&,0,3),'thou').$1.'alone'/gei;
 $text =~ s/\byou(\s+)yourself\b/Thou Thyself/gi;
 $text =~ s/\b(are|were)\s+you(?=,\s*O\b)/lc($1) eq 'are' ? 'art Thou' : 'wast Thou'/gei;
 $text =~ s/\byou remained a Virgin\b/Thou remainedst a Virgin/gi;
 $text =~ s/\byou brought forth\b/Thou broughtest forth/gi;
 $text =~ s/\blest you dash Thy foot\b/lest thou dash Thy foot/gi;
 $text =~ s/\b(in|to|of|for|with|from|upon|unto|through|by|before|after|against|beside|between|among|around|behind|beneath|beyond|under|over|toward|towards|within|without|at|on|except)\s+Thou\b(?!\s+(?:Who|that|art|hast|wilt|shalt|dost|canst|couldst|wouldst|shouldst|mayest|mightest|wast|wert)\b)/$1.' '. _case_like('Thou','thee')/gei;
 $text =~ s/\bYou\s+([[:alpha:]]+)\b/exists $SUBJECT_VERB_FORMS{lc($1)} ? $SUBJECT_VERB_FORMS{lc($1)} : $&/ge;
 $text =~ s/\bwhy have You\b/why hast Thou/gi;
 $text =~ s/\bhave You\b/hast Thou/gi;
 $text =~ s/\bhas you\b/hast Thou/gi;
 $text =~ s/\b(are|were) You\b/lc($1) eq 'are' ? 'Thou art' : 'Thou wast'/gei;
 $text =~ s/\bYou who\s+([[:alpha:]]+)\b/exists $SUBJECT_VERB_FORMS{lc($1)} ? 'Thou Who '.substr($SUBJECT_VERB_FORMS{lc($1)},5) : 'Thou Who '.$1/gei;
 $text =~ s/\b(loving|entreat|entreating|praying|beseech|remembered) You\b/$1.' '. _case_like('You','thee')/gei;
 $text =~ s/\bout of you\b/out of Thee/gi;
 $text =~ s/\byou(\s+)(are|were|have|do|does|did|will|shall|can|could|would|should|may|might)\b/_case_like(substr($&,0,3),'thou').$1._case_like($2,$AUXILIARIES{lc($2)})/gei;
 for my $pattern (@OBJECT_EXCEPTIONS) {$text =~ s/$pattern/my $v=$&; $v =~ s{you\z}{_case_like('you','thee')}ei; $v/ge;}
 $text =~ s/\byourself\b/_case_like($&,'thyself')/gei;
 $text =~ s/\byour\s+([[:alpha:]]+)/my $w=$1; _case_like(substr($&,0,4),$w =~ m{\A(?:[aeiou]|hour|heir|honest|honou?r|heavenly|eternal|everlasting|almighty|infinite|immortal|only|omnipotent|omnipresent)}i ? 'thine':'thy').' '.$w/gei;
 $text =~ s/\byours\b/_case_like($&,'thine')/gei;
 $text =~ s/(?<!sinews )\b(to|unto|for|with|from|in|upon|on|before|after|through|by)\s+you\b/$1.' '. _case_like('you','thee')/gei;
 $text =~ s/\bAmen I say to Thee that ye, who have left all things and followed Me\b/Amen I say to you that ye, who have left all things and followed Me/gi;
 for my $token (keys %saved) {$text =~ s/\Q$token\E/$saved{$token}/g;}
 for my $pair ([qr{\bo\s+lord\b}i,'O Lord'],[qr{\bo\s+god\b}i,'O God'],[qr{\bo\s+father\b}i,'O Father'],[qr{\bo\s+son\b}i,'O Son'],[qr{\bholy\s+spirit\b}i,'Holy Spirit'],[qr{\bholy\s+ghost\b}i,'Holy Ghost'],[qr{\bjesus\s+christ\b}i,'Jesus Christ'],[qr{\bson\s+of\s+god\b}i,'Son of God'],[qr{\blamb\s+of\s+god\b}i,'Lamb of God'],[qr{\bmother\s+of\s+god\b}i,'Mother of God']) { $text =~ s/$pair->[0]/$pair->[1]/g; }
 $text =~ s/\bThou who\b/Thou Who/g;
 $text=_batch8($text);
 $text=_batch12($text);
 return $text;
}
1;
