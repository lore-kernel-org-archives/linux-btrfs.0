Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.16.65.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693613;
	b=oaHdMr8fp+WaWDI1gzdU+Q5c3NySbTrpVA8LRsSeeDeoeh65bw/vFNXJWVpDI0Eac3C6
	 GkX2u35L2sDehUNnS4tM3WbZbYWzPBdf1PD1QFPAhFBR/wCrjs+3I4vnWw4Rsye/5ycSz
	 /l+TJT6GHqZfAT7XXCDKVfZwt2qE6c9RxNLJjwjIWcnyZ5Qiz+DbR370znMvheNC491B2
	 znALouDffWU/agDAcY8RDnIuJYFsvFGGBE1B5kWIAaKqL6Mq1KUNRZZ0OUQa8fVtbPHEs
	 1HisrSZAUVhdgA9ydZQdPihyHO4HSzKWT7STpFLU+9+1hkhb6zT3Tq1NVLzgmxBlFzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693613;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=+c3hsSJed0td+v+YNhzHV8dTk8edo8QQwueMDFYXLVg=;
	b=N6j5DJ5kAhXVyeWospLDQnDeGguQS5+COPz6pJwtg/GVWTjI+Emtm7cvf5/0bTD4jz6T
	 O3J+f1IV0rJldWP+geToC0XpHBJWDHZaGwr5/h9GHxJ46dogzo1jepyivSwiDhvdpsOyr
	 FIEFaJSMlN8BkH32QoHJKib5a8tdTKY3PnIuwQMQQZciv3O/9ZDZPF86+nCIQQgsGYW7X
	 q8yPAotDNt1LtqPTSpobDhtwvwwrsscpLY5uwom7C3cDyFXF4FiaaD4/lMXegQ2QqZp+o
	 bHboQi8yizhYgmH65FfiYOxTXXkIBlX6R4S2ji8HYK6C/zVW/ON4ojDeWBjr2TlZa0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=knowledgelink-corp.jp;
	spf=pass smtp.mailfrom=blh4s.4306961.manager.combzmail.jp;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=MK7GhgdW;
	arc=none smtp.remote-ip=160.16.65.155
Received: from blh4s.4306961.manager.combzmail.jp (blh4s.4306961.manager.combzmail.jp [160.16.65.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E189606A32F
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E189606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=knowledgelink-corp.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4s.4306961.manager.combzmail.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=MK7GhgdW
Received: by blh4s.4306961.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jk1h60HBhz1L; Tue,  8 Dec 2026 01:33:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796693131; x=1796721931;
 bh=+c3hsSJed0td+v+YNhzHV8dTk8edo8QQwueMDFYXLVg=;
 b=MK7GhgdWNrbulXJIhXbeAeh/a63lDpnj6BWbNcgV3vTJx/iyHw/Sxc/R/M5IGPmnZgSagmKRL
 1ZDuPGJYGqxyM3H9Kde6h6fT6b6/hmioJS/wR94/IYL2AwZWDHU3f7mw4G8n+MVy6AdmfXV8DIi
 jG3w21vabyTJa9+y24cgyn/w7tqEfPcMS0YjPkx4bN26Te7svfrIhvshQCsxsCq+fB+rOLLEzhG
 rq1Y3uE/vG+CjR94LfipwTSGnyDPbkBuxXfKI78WjbZDMfURp9L4N5hbb6eHFwfbWGHfn6HwBQY
 9kCk7D6a/FR9xVf+54ABhZKUiYQbkFiPC+FnYBEx9rRA==
Content-Transfer-Encoding: base64
X-Listid: Publication-5e79a59f32704dff94d6dca80d28ccdd
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth:
 58aua3956n9770e7bfaf957b8c1ac54ce71xcdd95e0c7690i63cf0b2l-c1b1e782fd10
From: =?UTF-8?B?56We55Sw772c5LiA6Iis56S+5Zuj5rOV5Lq644OK?=
 =?UTF-8?B?44Os44OD44K444Oq44Oz44Kv?= <info@knowledgelink-corp.jp>
To: linux-btrfs@vger.kernel.org
Subject: =?UTF-8?B?56S+6ZW344Gu5Lya56S+44Gu44CM44Ko44O844K5?=
 =?UTF-8?B?44CN44CB44GE44Gk6L6e44KB44G+44GZ44GL77yf?=
 =?UTF-8?B?44CQ57WM5Za26ICF6ZmQ5a6a44K744Of44OK44O8?= =?UTF-8?B?44CR?=
Message-ID: <3bcE4xHAStl2UyaDgILT27-1796693006816@knowledgelink-corp.jp>
Date: Tue, 08 Dec 2026 01:23:26 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOODq+ODvOODq+OCkuaxuuOCgeOBn+OCieOAgeekvuWToeOBr+i+nuOCgeOCi+OBqeOB
k+OCjeOBiwrjgIDjgIzov7fjgo/jgarjgY/jgI3jgarjgaPjgZ/jgIIK44CACuOAgOOBk+OCjOOB
vuOBp+OBqzQsODAw56S+5Lul5LiK44G444Gu5pSv5o+044GL44KJ5YiG44GL44Gj44GfCuOAgArj
gIDigJzlh6HkurrigJ3jgpLluLjli53pm4blm6PjgavlpInjgYjjgosK44CA44Or44O844Or44Gu
44Gk44GP44KK5pa544KSCuOAgArjgIDmrKHjga7mnJ3npLzjgYvjgonlrp/ot7XjgafjgY3jgovl
vaLjgacK44CA5YiG44GL44KK44KE44GZ44GP5LiB5a+n44Gr44GK5Lyd44GI44GX44G+44GZ44CC
CgrilI/igKYgT3ZlcnZpZXcg4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm
4oCm4oCm4oCm4pSTCuOAgArjgIDjgIzjgYLjgYTjgaTjgYzovp7jgoHjgZ/jgonjgIHjgYbjgaHj
ga/lm57jgovjga7jgYvvvJ/jgI0K44CACuOAgOOAgOOCqOODvOOCueOBq+mgvOOCieOBmuKAnOWH
oeS6uuKAneOCkgrjgIDjgIDluLjli53pm4blm6PjgavlpInjgYjjgovjg6vjg7zjg6vjga7jgaTj
gY/jgormlrkKCuOAgOOAgOOAgOOAgOOAgOOAgOOAgOOAgOKAleKAleKAlQrjgIDjgIDml6XjgIDm
mYLjgIAxMuaciDnml6XvvIjmsLTvvIkxMzowMC0xNTowMArjgIDjgIDjgIDjgIDjgIDjgIAxMuac
iDIz5pel77yI5rC077yJMTM6MDAtMTU6MDAK44CA44CA44CA44CA44CA44CA4oC75YaF5a6544Gv
5ZCM44GY44Gn44GZ44CCCuOAgArjgIDjgIDkvJrjgIDloLTjgIBab29t54Sh5paZ6ZaL5YKs77yP
5a6a5ZOhMTAw5ZCNCuOAgOOAgOS6i+WLmeWxgOOAgOODiuODrOODg+OCuOODquODs+OCr+OCu+OD
n+ODiuODvOeqk+WPowrjgIAK44CA44CA6Kmz57Sw44Gv44GT44Gh44KJCuOAgOOAgGh0dHBzOi8v
a25vd2xlZGdlLWNvLmpwL3J1bGUvCgrilJfigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbi
gKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbigKbilJsK44CACuOAgArjgIDlpJrj
gY/jga7npL7plbfjgajjgYroqbHjgZfjgZnjgovkuK3jgacK44CA44GT44Gu44KI44GG44Gq44GK
5oKp44G/44KS44KI44GP5Ly644GE44G+44GZ44CCCuOAgArjgIDjgIDjg7vjgqjjg7zjgrnjgYzo
vp7jgoHjgZ/jgonjgIHlo7LkuIrjgYzlpKfjgY3jgY/okL3jgaHjgosK44CA44CA44O75pyd56S8
44Gr6YGF44KM44Gm44GP44KL56S+5ZOh44GM44GE44Gm44KC44CB6Kqw44KC5L2V44KC6KiA44KP
44Gq44GECuOAgOOAgOODu+WQjOOBmOODn+OCueOBq+OAgeavjuWbnuiqrOaVmeOAguOBneOBruW+
jOOAgeiHquW3seWrjOaCquOBq+OBquOCiwoK44CA56CU5L+u44KC44CB44Kv44Os44OJ44KC44CB
6KmV5L6h5Yi25bqm44KC6Kmm44GX44Gf44CCCuOAgOOBneOCjOOBp+OCguaUueWWhOOBr+e2muOB
i+OBmuOAjOe1kOWxgOOBr+S6uuasoeesrOOBquOBruOBi+OAjeOBqOaEn+OBmOOBpuOBhOOCi+OA
ggrjgIAK44CACuOAgOOBneOCk+OBquOBiuaCqeOBv+OCkuino+axuuOBl+OAgeaIkOaenOOCkueU
n+OBv+WHuuOBmeS8muekvuOBq+S4gOWkieOBleOBm+OCiwrjgIDmnKzos6rjgpLjgaTjgYTjgZ/j
gIHjg6vjg7zjg6vjgaXjgY/jgorjgpLjgYrkvJ3jgYjjgZfjgb7jgZnjgIIKCuOAgArigJUg44K7
44Of44OK44O844Gn5b6X44KJ44KM44KL44GT44GoIOKAlQoK44CA44O744Or44O844Or44KS5aKX
44KE44GZ44Go56S+5ZOh44Gv6L6e44KB44KL44Gu44GL77yf44G444Gu562U44GICuOAgOODu+OA
jOWnv+WLouOBruODq+ODvOODq+OAjeOBruaxuuOCgeaWuQrjgIDjg7vjgIzlrozlhajntZDmnpzj
gI3jga7mjIfnpLrjgavmm7jjgY3mj5vjgYjjgovmlrnms5UK44CA44O744Ko44Op44O85pmC44Gr
5LiK5Y+444GM44GL44GR44KL44CM5LiA6KiA44CNCuOAgArjgIAK44CA44GE44Ga44KM44KC44CB
57+M5pel44Gu5pyd56S844GL44KJ6Kmm44GX44Gm44GE44Gf44Gg44GR44KL5YaF5a6544Gn44GZ
44CCCuOAgArjgIDoh6rnpL7jga7ntYTnuZTjgavluIzmnJvjgpLmjIHjgaTjgZ/jgoHjga7msJfj
gaXjgY3jgpLlvpfjgonjgozjgosK44CA5YaF5a6544Go44Gq44Gj44Gm44GK44KK44G+44GZ44Gu
44Gn44CB44Gc44Gy44GU6KaW6IG044GP44Gg44GV44GE44CC44CACuOAgArjgIAKXy9fL18vXy9f
L18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fLwoK44CA5LiA6Iis56S+5Zuj5rOV
5Lq644OK44Os44OD44K444Oq44Oz44KvCuOAgOadseS6rOmDveWNg+S7o+eUsOWMuuelnueUsOWw
j+W3neeUujEtOC0zCuOAgOOCu+ODn+ODiuODvOeqk+WPo++8mjAzLTUyNTYtNzYzOAoK4oCm4oCm
4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm4oCm
4oCm4oCm4oCm4oCm4oCmCuOAgOODoeODvOODq+ahiOWGheOBjOS4jeimgeOBquaWueOBq+OBr+OB
lOi/t+aDkeOCkuOBiuaOm+OBkeOBl+OBvuOBl+OBpgrjgIDlpKflpInnlLPjgZfoqLPjgZTjgZbj
gYTjgb7jgZvjgpPjgIIK44CA44GK5omL5pWw44Gn44GZ44GM5LiL6KiYVVJM44KI44KK5omL57aa
44GN44KS44GK6aGY44GE6Ie044GX44G+44GZ44CCCuOAgArjgIDphY3kv6Hjga7op6PpmaTkvp3p
oLzjga/jgZPjgaHjgokK44CAaHR0cHM6Ly9mYy1rbm93bGVkZ2VsaW5rLWNvcnAuanAvbWFpbC8K
Cl8vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy9fL18vXy8K
