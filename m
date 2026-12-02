Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.69.250.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170196;
	b=eJJOWYhUipo2AXP5qo3Wdfva8B7VBQyQHF+h+i5A9RvvO18ZEM2ujpeQ4MFSOZvF2fZP
	 dvjzQ9ZHgyPUy7RWpgp0x+1ypEM0QDPZQKPbklUXzrxNpRi9I5h3G+UZBHDrM5VR//SWj
	 l/PeIj3aQlp8PXOGzKFB4LfkcWP85lQQX6021v4szMgEo+oth9YduD+u3lfsNtFxY9cJL
	 jXSjPo0vb1tXVx0Hg/sLqGqELP00LDtalDpG/B8LpNcA/sWUcTXS0EVqF2oOHyKMxGPse
	 oKZjXa0k8BPtU7kWsrciHLlWUY6au4bIOZRyGOOV6ikK4qKURdbyk7109qODs2EdPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170196;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Transfer-Encoding:
	 X-Listid:MIME-Version:List-Unsubscribe-Post:List-Unsubscribe:
	 X-Ip-Auth:From:To:Subject:Message-ID:Date:Content-Type;
	bh=6z+b802Bf4Tfv479IVh0m7JrfD56jcZrwWhAAJyJGlc=;
	b=kJmgOcwaOBZdFC2/yLEGle87LmenkhrlcJFC8JRFnO1YGKjcfsvyV9zG9LsCA+cweeK6
	 0ymEqazzUc/p9deKDG16OjXyD9U+RYPxQWueBgV6sMQVkJVoAa8Uune5SBPbqCrVJVIVH
	 OEli+ChMiojVJLD/A8hlMlU8Pr/GyXZ071SSj+RtWTN69rvgSfRTKoJQC9qO+4vQ1HUKK
	 O8l2o5Qv9z/fDzzx2sniAGsIRN+iHb/Wa79lns4hECjUOqNX7mcC5ucQtGdRhXYylc9y7
	 8qxjHcT6xHRjWqeNdUVTtxWhZp2fQD4xfU1U1jRAqRuWasm/bl3AiOc2tPV8Ru2N8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fc-seminar-online.jp;
	spf=pass smtp.mailfrom=blh4.eipalloc-082e516cb5537dc01.mailmsg.net;
	dkim=pass header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=cpRjaQnA;
	arc=none smtp.remote-ip=52.69.250.214
Received: from blh4.eipalloc-082e516cb5537dc01.mailmsg.net (blh4.eipalloc-082e516cb5537dc01.mailmsg.net [52.69.250.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57BC3606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 00:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fc-seminar-online.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blh4.eipalloc-082e516cb5537dc01.mailmsg.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=cpRjaQnA
Received: by blh4.eipalloc-082e516cb5537dc01.mailmsg.net (ESMTPstandard, from userid 0)
	id 4jfJ6N14vbz2Q; Wed,  2 Dec 2026 00:09:48 +0000 (UTC)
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
 q=dns/txt; s=tps-dkim; t=1796169808; x=1796198608;
 bh=6z+b802Bf4Tfv479IVh0m7JrfD56jcZrwWhAAJyJGlc=;
 b=cpRjaQnA/fnHiHM5SMvDIVClICT5vQU4GzNGmnBdKp8fjMwHjfNCkFna0M7jNsl05nL+2vNHW
 PMNkpv0DrEqCB4pN/9AC+2bLPIuv9vsAF2HimsC6gUNoRyqssOFtPHMu/uX9Chp9R5+UkvFAdta
 Uhi5IHKOwVZAZZ6pC6BZob0dJ7xfZdfW3IwZq0kG07e02ryA55nHv9RPCaCU6KAj6rDglIz1jTI
 /wkuwTTE8gDmywq0RKXye9JV3dHL0nrbG2iEim0vRL5nFNbvEjbwxTtxtp/XuloVfhEKVBr/QWa
 82b1YPlWsbUiYchzjluyPArqyTNf6r2KuVED2FGlHXwg==
Content-Transfer-Encoding: base64
X-Listid: Publication-a9b3a66d55024042ade06f37418ed2a0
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
From: =?UTF-8?B?5bCx5Yq056e76KGM5pSv5o+05LqL5qWtIOiqrA==?=
 =?UTF-8?B?5piO5Lya?= <info@fc-seminar-online.jp>
To: linux-btrfs@vger.kernel.org
Subject: =?UTF-8?B?6Zqc5a6z6ICF44Gu5bCx5Yq044KS5pSv5o+044CC?=
 =?UTF-8?B?5paw6KaP6ZaL5qWt44OR44O844OI44OK44O85Yuf?= =?UTF-8?B?6ZuG?=
Message-ID: <5JWzWk0R5jrzxz0tXpkmtQ-1796169777017@fc-seminar-online.jp>
Date: Wed, 02 Dec 2026 00:02:57 +0000
Content-Type: text/plain; charset=utf-8

44CACuOAgOW6leWgheOBhOekvuS8mumcgOimgeOBqOOAgeWFrOeahOe1puS7mOOBq+WfuuOBpeOB
jwrjgIDlronlrprnmoTlj47nm4rjg6Ljg4fjg6vjgpLjgoLjgaQK44CACuOAgOWOmuWKtOecgeio
seiqjeWPryDjgIzlsLHlirTnp7vooYzmlK/mj7TjgI3kuovmpa3jga4K44CA5paw6KaP6ZaL5qWt
44OR44O844OI44OK44O844KS5Yuf6ZuG44GX44Gm44GE44G+44GZ44CCCuOAgArjgIAK44CA4peH
77yR44Ko44Oq44Ki77yR5LyB5qWt5qeY6ZmQ5a6a44Gu44Ko44Oq44Ki44OR44O844OI44OK44O8
5Yi244Go44Gq44KK44G+44GZ4peHCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gJzli5/pm4bjgqjjg6rjgqLjgJwK44CA44CA44CA5YyX5rW36YGT77yP6Z2S5qOu55yM77yP5bKp
5omL55yM77yP5a6u5Z+O55yM77yP56eL55Sw55yM77yP5bGx5b2i55yM77yP56aP5bO255yMCuOA
gOOAgOOAgOiMqOWfjuecjO+8j+agg+acqOecjO+8j+e+pOmmrOecjO+8j+WfvOeOieecjO+8j+WN
g+iRieecjO+8j+adseS6rOmDve+8j+elnuWliOW3nQoK44CA44CA44CA5paw5r2f55yM77yP5a+M
5bGx55yM77yP55+z5bed55yM77yP56aP5LqV55yM77yP5bGx5qKo55yM77yP6ZW36YeO55yM77yP
6Z2Z5bKh55yM77yP5oSb55+l55yMCgrjgIDjgIDjgIDkuInph43nnIzvvI/mu4vos4DnnIzvvI/k
uqzpg73lupzvvI/lpKfpmKrlupzvvI/lhbXluqvnnIzvvI/lkozmrYzlsbEK44CA44CA44CA6bOl
5Y+W55yM77yP5bO25qC555yM77yP5bKh5bGx55yM77yP5bqD5bO255yM77yP5bGx5Y+j55yMCgrj
gIDjgIDjgIDlvrPls7bnnIzvvI/pppnlt53nnIzvvI/mhJvlqpvnnIzvvI/pq5jnn6XnnIwK44CA
44CA44CA56aP5bKh55yM77yP5L2Q6LOA55yM77yP6ZW35bSO55yM77yP54aK5pys55yM77yP5aSn
5YiG55yM77yP5a6u5bSO55yM77yP6bm/5YWQ5bO277yP5rKW57iE55yMCuOAgArilI/ilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIEK4pSDIOWOmuWKtOecgeioseiqjeWPr+S6i+alreOAgO+8oDEy
LzExKOmHkSkgWm9vbemWi+WCrArilJfilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK44CACuOA
gOOAgOOAgOOAgOOAgCAgICDiiJLjgIDvvJHjgqjjg6rjgqLvvJHkvIHmpa0g6ZmQ5a6a44CA4oiS
CuOAgArjgIDjgIDjgIDjgIDjgIDjgIDlpKfkurrjga7nmbrpgZTpmpzlrrPjga7lg43jgY/jgpLm
lK/mj7TjgZnjgosK44CAIOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAjOODh+OCo+ODvOOCreOD
o+ODquOCoiBJVOOCqOOCreOCueODkeODvOODiOOAjQrjgIAK44CA44CA44CA44CA44CA44CAIOaW
sOimj+mWi+alreODkeODvOODiOODiuODvOWLn+mbhuiqrOaYjuS8mgrjgIDjgIDjgIDjgIDjgIBo
dHRwczovL2RlY29ib2NvLWZjLmpwL2RjYXJlZXItaXQvCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gIAg44CA44CA4oCVIOaPkOS+myDigJUK44CA44CA44CA44CA44CA44CAIOOAgOODh+OCs+ODnOOC
s+ODmeODvOOCueagquW8j+S8muekvgrjgIAKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQrjgIAK44CACuOAgOOBhOOBpOOCguOBiuS4luip
seOBq+OBquOCiuOBvuOBmeOAggrjgIDjgIAK44CA5Y6a5Yq055yB6KqN5Y+v44Gu44CM5bCx5Yq0
56e76KGM5pSv5o+05LqL5qWt44CN44GuCuOAgOaWsOimj+mWi+alreODkeODvOODiOODiuODvOOC
kuWLn+mbhuOBmeOCiwrjgIAK44CA44Kq44Oz44Op44Kk44Oz6Kqs5piO5Lya44Gu44GU5qGI5YaF
44Gr44Gk44GN44GU6YCj57Wh5beu44GX5LiK44GS44G+44GX44Gf44CCCuOAgArjgIAK44CA5pys
5LqL5qWt44Gv44CB5YWs55qE57Wm5LuY44Gr5Z+644Gl44GP5a6J5a6a55qE44Gq5Y+O55uK44Oi
44OH44Or44GoCuOAgOekvuS8mumcgOimgeOBruaLoeWkp+OBqOWItuW6puOBruaUr+OBiOOBq+OC
iOOCiuOAgQrjgIDmma/msJflpInli5Xjga7lvbHpn7/jgpLlj5fjgZHjgavjgY/jgYTjgajjgZXj
gozjgabjgYTjgb7jgZnjgIIK44CACuOAgArjgIDnibnliKXjgarmpa3nlYzntYzpqJPjga/kuI3o
poHjgafjgIHmnKrntYzpqJPjgYvjgonjgafjgoLlronlv4PjgZfjgaYK44CA44K544K/44O844OI
44GE44Gf44Gg44GR44KL44K144Od44O844OI5L2T5Yi244KS44GU55So5oSP44GX44Gm44GK44KK
44G+44GZ44CCCgrjgIDoqbPntLDjga/jgZPjgaHjgonvvJ7jgIBodHRwczovL2RlY29ib2NvLWZj
LmpwL2RjYXJlZXItaXQvCuOAgArjgIAK44CA5Lit6ZW35pyf44Gn6IWw44KS5o2u44GI44Gm5Y+W
44KK57WE44KB44KL44CB5paw44Gf44Gq44OT44K444ON44K544KS44GK5o6i44GX44Gu5pa544Gv
CuOAgOOBnOOBsuOBk+OBruapn+S8muOBq+OCquODs+ODqeOCpOODs+iqrOaYjuS8muOCkuOBlOim
luiBtOOBj+OBoOOBleOBhOOAggrjgIAK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSBCuOAgOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAgEZD6Kqs5piO5Lya5LqL5YuZ5bGACuOA
gOmbu+ipse+8mjAxMjAtODg5LTg1OQrjgIDkvY/miYDvvJrmnbHkuqzpg73kuK3lpK7ljLrpioDl
uqc3LTEzLTYK4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV
4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCVCuOAgOacrOODoeOD
vOODq+OBruOBlOS4jeimgeOBquaWueOBq+OBr+Wkp+WkieOBlOi/t+aDkeOCkuOBiuOBi+OBkeOB
hOOBn+OBl+OBvuOBl+OBn+OAggrjgIDkuIvoqJjjgqLjg4njg6zjgrnjgojjgorjgIHjgYrmiYvn
tprjgY3jgpLjgYrpoZjjgYTjgYTjgZ/jgZfjgb7jgZnjgIIK44CA4pSX44CAaHR0cHM6Ly9kZWNv
Ym9jby1mYy5qcC9tYWlsLwrilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK
