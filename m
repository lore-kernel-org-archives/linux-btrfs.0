Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443276;
	b=dAWZkWi5qt1MSUaJmjNT0xnCSg9pZB3gpalrZxcggEua2CFswTJ3wdVhnY3XJe/RqnzP
	 qOngnZ11WwR/A/QPfp1TMkts1U8AK3k8BIrD62wPSY/kDl2on02/OxLv/nw3rN0HPZwWe
	 YDFE6q8WosCLSgX3bkgi7sn3eK8xyIKrQtIZB6zoUTi8MrUXFI6wyfqAlC3oXHjj473pD
	 LC4g1NVwomNmjxTh7PCTGAroCw1YNQMd4pM28SFDedKnMeT6X+OAl9qPv3AlG+WBCwm0L
	 kDfy4eUmV+NHrThe/c7J06RxmquLJeomqxPYHSOqR13N75M1U5ensElXOF6gtWwZjQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443276;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=L1ZR+7gNSIlWt70QBqRv4eXnbAwhgkjmwX8kTRSRnSw=;
	b=CCvTDUda1VPKeFfRdrXoIB8t2rXi/lVtjzajsjORnZerYeB7gzOl7VMh8b3sjREJAXV/
	 W5glXSD9ZNZJXBVYgztDf2HHso4qxsuYr5RVMOAdvI9r2dPh70ZpXwGWaBJWw5A7uJC0N
	 lBskI+iHjjSV2eesiYtQcxpDioDBtIJVZYLia3DTqTBNw+iOkokFtuvoXADXXpvGGSDZd
	 51KXpx+BoNBoBpIph5/JLNPFxWsa7/2loGolSqD+KloAffC48wcSAX7k19xR+vVMPgtFA
	 cuhXjMRGPzqMoToizfdZ21OpELv6UwDWITQZt02dacvDwqOCIA3fnpcj+J/dODQSDgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=pS9mkyUA;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E28606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=pS9mkyUA
DKIM2-Signature:  i=1; m=1; t=1798443273;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:hoMA2K3bDgBjZP+Uy+oUfwPSmU4t
   KmYjqmBFHRYuvZPajx08xfUgdzBliGlIph9sXkGqUnUX6OjnK3y4b1Ai1PhHAVVyUFzWtEXlN4X
   y0OB3HSU1ZbSM3iSyNYgBV7AVTzbTe9TBZ6kSUnNAca5sjxdXaygq3UndkzENSLx0D91xTfAEyr
   YAbwM0SMKktP+B3pFh01QwH3uha20r0hjob0dwpo6uUZZAq0cmtJMRtTyoHUhrwQqYYTbwu1VTZ
   AJIdUGMIKsLpv0Pj2somAl3aNioxVLHI40KJXkIQ79asO4PGsMdZIhBdqtROngxvVl4pTByWFRx
   cMpYvnl1XZa2Dw==;
Message-Instance:  m=1;
 h=sha256:
   80VDDPL7oNeoXSo5o19Ob4oWFz7B06X/sZN0jh5tR8o=:
   33VCAH1700oyEbnOJnoBA4PejuyDmlSno5jJmOWSC70=,
  sha512:
   3zmlvCpJ+a0UtYfCz93aUHoSnh/jCk3JsFFZfslenTR5Nsj2dzA9zDZUEUCNJNubWBYstPj0ItQRvZJ3Y+sSDg==:
   cjHtv1RqOU8Gp7+ukY0GnfC2Xt8///ZP2v0clVpPM17vIQMqFka2OZFcNVV6wLDxLD3A608uWt/ybikkZWf5Yg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798443272; x=1799048072; i=quwenruo.btrfs@gmx.com;
	bh=L1ZR+7gNSIlWt70QBqRv4eXnbAwhgkjmwX8kTRSRnSw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=pS9mkyUAUpNp4clm5cVnM8ahx6u8Z9cXfoaFAn3/q3NQEEXhgw/SHL83UY3fMI0y
	 iix0zN7LbxfnPuK9tjxzyPRJuxPFgz/1hFo1Ny/NQ8S9zxV5Ujm92MQMUMYtoYx+l
	 r46OaZRGJIJJT6AnOxaqpcnMZQyRHFhyFXanGBuwrZgR3UU37O64wuE0FO7wDe9S/
	 ldqYn7sAsaBfMuD4AQhtyGD97oTx9OxDmvrnnssMMO38BjXw8E2oEVXU4atMnU8q8
	 WVBtk2vvA0PlEdNo+QkJtKHGznMXnCyEx6vrnx2mr5q9ZXFmyNvTZ4Sb0DCSXBA3k
	 JcqFgZAQzOffWm+H7w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1M1psI-1xkIAx2Kuu-0013pI; Mon, 28
 Dec 2026 08:34:32 +0100
Message-ID: <77ada769-74e8-455d-bae2-88f64853f276@gmx.com>
Date: Mon, 28 Dec 2026 18:04:28 +1030
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: scrub: do not use a wrong rebuild for readable
 sectors
To: Christoph Berliner <caberliner@gmail.com>, Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
References: <20261228001055.1976886-1-caberliner@gmail.com>
 <20261228072542.38756-1-caberliner@gmail.com>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <20261228072542.38756-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wxuXuOQFnGVuiKIPLOKsTD4g6hG+Dfim4ShjudljkRibmcV6/RY
 zpYLJPWjhXwI85DtvyXVpTe648z2yoQ8haFLIyle1/k38/481OReyN3xgeZqFHWCtx+f5hG
 zVORroMv917OPW8hGEKUCV7xyYbroDOF4knOiabFE1zbG9dp3x+/3Nli/LjZSOqMgsSpUsr
 nw0R8y90c/B4goLa4GePw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:XKoPSnlJnR0=;9k7WHLgRGw4e78pxyz+PFB46IQP
 dQ9X1XMbHw7XmWOjzfC2BgJcEtLiDnv+8OCTHDdXE3Q95UMR17fGTzZk0CNY43QYh7EY3zz+5
 ZWyXKniHwka4s5wwT9VQFWL0MSGQLRa2WNUkOY+7zNNERePW/ct3qKYjaMIG/yCTpmQIJJGok
 /EgehJR3BdoDWIrrtVkX2mVphAxONxNeq4xg/VqXAwpYxVSph8aoCyAY/iPpuWZzwMi4HjFj6
 Td6zI3Z/bWY75WBJRHN6LyU1jChB5ajZA2jYneFR0/TYl60iHydh9q6YAyhyeeZ9gIjppU747
 UZgTWgpgRw5dgnHK6UvUl7tIPQcIdj/DjFllEvdf1Z9yblJFXefX9p90krZtyE9G176/AhSp9
 3fGvjpnXI0jfJS+6/7F6Njl/GXAeYZ2p2wOnUUMfuO2FH0xU5ugn+Ek9ecEfqT02Twc5CJRs2
 PHF1nHxREVSPAtNOKIEp1jDhoLVOCHo2GPr1VrDGQLvQbn/m7uV0P+bGdmvdBMETA7NdiGVkS
 JP2PbyAEoNqDBWEwj429drQVyd78XkZn6hUdh401tjFXRdqGWWJzonN61Uqe4cRqiRT6xf3e8
 g1dfIeLreCFvFzk5hf/ffvauLtUrjqiTW+XKuw0hCQxvtLqUKEYcMcsFU6lT4otoba7d+xuSx
 2UZ1IX5mgLyqtGbQ6Tm00MjE2xFJroqCKa7e/d2VOuOaCk4qAqoxfxsG0YT7O0gCXdpU/w9mO
 mNaBp/M9/meUOIZmqVBisEiywSVfKPzvWWMOMp2BGrc9HypZGJO+8hr/ezOToOO2LVuGRia7r
 hPSsGiWhb+CNllfw2nBQ0OF73U/ja43sLnnK7JektfMTHK0z+L5Z9WFgItgEeXSTKp629vu/7
 eIAQuzONBq3fp8ZMBUbksXod0SFzZZJ1r5KiT0E30ECwPPOG59B5A2AWMYQ5tVUkgmeYZa/6P
 oQADOci4xKcoITcQIKKO0nNGCY5SYdrkwVjyXy/ekPYnqwP2uCkM3ML4ebV87JGG9Oat1ayrq
 tHDRF5UdO3qh+goEPQQoXK8nTXLaXwMyfk3t31nl3IYCcl4Q4QlkD4A2hG2hIz6oz17R89oL6
 D8EChCRPByUO1OHy+JMfXSOpiK4MLfA5wzKfRV98vtjmz1wJVlVH+aMXOZRLw0hK0ujXvc1GX
 kC7pMxDFak3YDAiNQQmgSS6z+yCCIHqG2tS9/lUNA78Qguw8h+/FAed1yX9jI9/24UZxuZq7H
 drrpqLc+sA5qt5Hl1goWdoFJe8TKSTbE0psxfABHlUqKJpTQ78uXvQVjyteURrsLrAIz8AbQk
 y1N5LXqbxvmFG/hqXLzA5fX8GWdUW9Ctg614h5zumXuIZLwMrdWf9wromca3aNzcZ5eDm2lQm
 bFrsYR/QJccl/7zPeZHOUez1D/4DAxpxsn57Noub9kq8vRY6NS+Sr2w/rCAYvmFKdsJuhUVEd
 kvzSFx9Ku2Zjzu0nI8ga9h7wJHCFYHkb/qGx5wNVjY4OxGxGcURzupzFj9ynl7TcTCAZjPsg+
 WM5BQXNNDZ7uHi/VG9msxiR5asMq/2ycVJe6eUWjGLJuEnRNG5LIpOv1FL6ZakMkhGig7gn0V
 AEAntXeswcItUBo3K7AnKl86llLKvWT64B0OIcWnZUbbeYTE6tw4VPAU2wykgDUl2K2SQjtOp
 U1oVluxYvbwPFdPJwWEDd1TdbWzu2/QxYPsdzONqMicdtvM7llm6VLitaNcBLI16uCZATSaGN
 rUxViLeVrnNIrVea7z0wFCIyX+l3C0/Rpo2R47WUvZrkYAZIXMsUZ/R9x/a7NdzpQ4JCEL+Lp
 U9Ngzg2E4dgaIb1jaBc1SLBoybyV2zXOpssFhMWk127dAXlAxpzvAYHgU+w5tp1O4ktzFRrK8
 vctIIg8AHqqS6ppREAup05tn82V7N1gaTxl8ezRQGQhaA6FALDfAOycVS2WWt6MNfZaFbbYjC
 UalZ3b7FQbVngeDog4C7clt3CVN5EvfCNrXKaLheMGu/BJa73VaNsuW792jbR4Nom76yhnlN/
 MbbfTAPCViP9OZUiKe/Eh7nT+DNqmLMJk15rLO9uw6dnahvxMm5pyy0JagUOukr243EKblqTl
 1LrxvzCcwhfLsm5FHZZ4+5/flwnd5KTnXNVA6Bv2MMlvvg1C+xh9u9xF66PsKMUce1cAfL4cU
 PHZrmszFGDHNPW1qVsAyY2dnegdmj3Y2DpYR2Roxf+foTlqKoYGxtkyRQiBHvsU1+qn+fHXhT
 SSo04X83htKKjaM9d1cJKBJ5e6hvc71SD7JzwTt37ig4AjZP7zJuulq5yqFxKBmYjul1DvtTB
 elaYm8JK1gGD2hmOKkdy0+p8Xrg+KtdxrJiRF0Ba6d/cQ5uoR4gOxS6t2lr5CO09NSh9eRvt4
 k8Z6NUEwugRorOE8E+przdAsFtX3ueB0HnDugaYWTZEtslSWv7RWp2gp1xvN6ye5rsAtM8qKz
 X+4O9iN1144NIGD4MH5tdwgu4/Drl/TiEdb+GByrB9u2C9p42BJrBnzKYGNqSxpLD1BH6uEIP
 1EwPM7PVqSF4NOV+VC82oEppekK9K49lOtAgK+Nqg/ygdTPsqO0Cd0lGmRBYdmjJVWt7HrJOA
 O7e1f5Q1I+esxo+bg5yPkuJKLQlo8V4FfhmaOVr/9uNzYFGjy4MUfMtgvYmvGk5pKnGnSU4jb
 DRRvmfI0xiN2caXRGHmYiKJuohYLZeKVDEv/K8Wn+VMiZAwIMsq/BW0ODRUPx+etMvChAhijH
 IdR8XC+IXh8rvAWWEGqyNoIMduHaNx9Ludti0d7qfrN2AAts6O4kH+nE9fd/lwsnUar8Um0fq
 7LMrL/4GO/jabXSBuaRXgOtvGjPUPaeKTJIIWEoFRaedJCwc4S+vakJBdannbJ/Dbw/S32jvO
 vpuRas9PL4VnpZhxjiDVsfQQFb6VCsA5yoBNPLfVc8mZ3Ks6V+n7wtrzgV9k4KZYcmRPYihyO
 jT1ZtpbVxZUbga5Cl1FCy8u08MJOu7ZT0kznzcjIPGrc3Rc+18FjQEQIqND/Bsphg/g42GHmd
 OJBU5MyoRWTXOhSwpmztg0qUjBcHvizVnxWwYO24XmuSBCfhmZUpeHCPOe21BF/1Cxa19Q1xx
 a+owMKDjP5bUEGXkosqcMzmJROXCodoT/4ww2P/GToZO/ZIoju964k0K22te4gWBMRU3miuyy
 cZeBSh2RxdD1+YIx+PPE7u4t6fYQStv9tjiIUMG9gx9FUHxwvCs0vjPmJ9tyVvuNe4JHxVXpQ
 6xAFyvsoeiLoBH4eZ5P23ke6N7Bgagpx0pbbUlgZS4TxlpgBjGisNQB/qVO5AZZDBqHjKfL78
 3Av6nc+CxjKn/zMb9qHZmvoB+7w3teeMe7Nz6mTD6cmhUH9fID4p0fNB5VuZp6a7Ll30doSys
 WZFzMoKpXtaPfZ2ZyXEqzR+9kSi1oKzNLcUVTnOfLPcHeCD6PhuiLj9PsWQRBBnzW7F7wQMs3
 8EkwefyWRPzi4ApD/RDpuA9Si7sAJw+wlvfvSKMdU4PhiqLc8xoGe+KUnLq05vfdkhYARK/GP
 7JzoiMOgYe/IJ+uNtW1q9Mk1CGv1aSsiwcE/geBe1eZOsK49t9ej7oKUUNywQ28Ieq3nTK964
 /X6pRyxnM0TtPbSI3wkzjx2eWjLiw4uVZWwyXupsioRidmtn4ZtJuA1K4WvoRNKs7um2lr8r+
 tKuTdopHzNkNkaPMghlCn08Qjr6ZdHKMkQKOgHt6UB6FfMKwIBvA9T1yqjnvyvcwP2ngHIHYW
 RVLAFWRyRRkNoUBLJWp5etYbZSW4vY2pYuZn9x/MIrtNMMxqIPyrZj6QCE0Y0AoYtqPSZj4ZE
 4VkqPLdi7OFYTWFIZNARC7vEqr59qhtYL3cz+/PAmYfH2/tnNIw2IgQA3Hd7dvCRJjLjB3LIT
 hwiXho/34nkYMMLquHwP7kvL7vRszQzge5SBMPNdyZGsYjmfpmR3WJXDQ2kFSP9U+JfcCsppY
 pkdI93/+UmtHDtONEW6vVYrV5mu4n/bkmTqRLDpcmnfr31cBHWKvO8TnaohwAmJ+5L0autYlt
 F3NAzhQYaB+6jtotkZwH+6cme1jZfzNVQWd6e96dUC2fMNla9Ko41y/wFhoQq+NKLVpF5TlNn
 c0j9qslLTvO0mU1ggXkqhO/XvDDKXRdQxoGPjwGQTJyr1tR6J8OiySJObT/bEu2ejdZjvCmZL
 +q4NHckuLant7mr1A6zZFWE+GoruYYIurGrjVJjttfG9qGadEO00jYyD/HSx9eC2YHuDpngXb
 GkGRm7SHsONYGGg8fti9BTJK8FIj8JaOhm1fOoK+EdB1R0wOKpFu9j4M3aVT6o0syNxvd9CTT
 wpAIsiaCb/epYjG0552AxH9o7zUwMSokqsX6+foXL0e+fseZVFbRdqELSRzPwkmaFCBvqvX/g
 72ucFbAoh0nYBrbAd3KIGVPzSXF3C7ahbUUhpQvliRdXbhFlGBw6uK7CSWuTkUD27lWDOUKg8
 BguSQJIXFOkc+So/Pf+1tEoNLpVvp5P7MoILPY2ymBuOYLlpQiht/jJGzdJZJ9SDdIIHD6HTH
 LEOU1wVdM25K/jHvZsRTfgpPKyTazLat44+De2iNHJQxO6i5bVH9WcDpLTJcSgPjDdhcg22rM
 gnOFACyvHAGFE66S5x7viT+fTCC/y60nLs48INniyAS/9fBs2H6YGZxXZT4ToXCucWeKe524o
 OLv1J7LFsdMauEW4uZLRezR+x8yvdp0yn+KTGnYbzW5ntWgH1kQIpmWjz0bkfkV6JAfKlIq7n
 WriMoVPiDokRyGgoO4TmTx/+mVjV9VEndtdWsfegtyaJ2eLhrwKARAFK9qyFU0SAk50Lk1eI8
 TdU3Pou0EIN6eSIQQ3xYMRI42+Qu565fgf2XJdW4tqW0H3pBgYnTwwrc+1qsNKGnD2ztgmoIF
 Hblb3EaU+2d2qusCBLgUOCUrWPNgEIxk5N8+tVh+/zxcmNN1I8sEbmOzIajyTLa93FOXRgas3
 A+RUtQbN0akRNmO/Ktjtlvc0gjw3FBriz8vZaaCOGtlbcZaE1HrnJ3AG7X29qkw42ojronIkG
 bKexEGgg6zBnmfuX9wHkCDpJD2eKSYU48VTN8lqBT/KDttGBDMaEXqLGBUWrMS5N3vx3wi5qN
 +7pHw9R1a5ZzYfAh0RQumsDL11i2Qi8Z6rDk865jVxUY+RZz98LYdt+YYw5Qv1f2hCAjaRatc
 Hh+oyOBskklS/2YtJbi4K0W676pBg3ZBKWQgggas3be5mQm3CYmn0kpcNxAlCkCXAtTP/ylFm
 5OMJubkgZ7/Sns5aahOeTlLPruw+LiCOg1ZRnL4oB6yE7lraibmAL1qIGoyVwi41htyB5fqHr
 C1ECt5NoT4S2AoCnoNAxPddfVApWy6kjx+t025Co+xlp5eiw5BKSqgHu6otO2IOkyV4boYEue
 /9l8mOw2Qj0kuv0TrGtJdpSxJ/TDe3eL5EEV0a9DWAHx5XSbJqXV8+4DbWSbe3RcvOdHCxBKJ
 dsHS9qm2oStEx0ANMy096ms9+5gEisI/EvO9l1adySb4ivo3Yt02RQTtocI7X8BBl9yKVysJ3
 Q3X+7uqr+66SOnZQa1/Dwzg5Mh1ThSsOCbXSvjGomceuajN6Gxcq0xB4fs0A8F1dxOV6PZwNV
 7LGc6U95JTICWh6uSTAE0asTk5eDgCZWw+2OjGIcWH608ONLFcBVB4txoXsWLKge0kS2GOY4b
 rp1wuECc/aO1h0YqlizJKsRhGHbRW7LKgrHMSOtg8QYW1lcjZcY0OygTf2vw4+HquvzS61Mh8
 o6J7SuE1vWb11lv71oOIUjPVzPxI+nJKHzDPIKD7C2lLbAvYUaOcIatY/uQRwKB2MVshBUy2L
 zBpdEaEw0nAioqCQCiB+c1lRWt3N5JDaaaiXSZbz1ZuwGwv9A7Rv22hn37vLwHycdmaq1Q5XD
 Yv6yZ60cTTHk6Wr/SRwhX9Z8d6FHH6n1b6DZLjiQYp5skWJxZzZwOuviDShuOX5W3v+fninnF
 XNn4l28mbd2VERJk0+fst+EyweNcyDiazb90aiqYwMyZ/gLqRsivipRncMNu2HrmfnlZctuwb
 A2+7YNGq3db3GzT0UeAKYlrwI1WgfMXLV5VDo6DplKzcBGY2RifLq49G/huKaEEYToHov/D9+
 +znVkesXQxqU80CesFIUVd9mwJ14c1lt34VO54l571VZ6UVYsbi/+3RYrBvDH0FE0qa6OLVaT
 mF6GJU2n7FEmAJKvGtZzhiGDLzuni/PXkNldGGlDM3HPyppSUi0xC7iBfpGrM8Ga/6KKdfL9K
 1vH4YMaiJHLksOqOxNmbKUIKzjuieQvMu+Lnh4uxC71Ip2/OD572b36vS/D7bYEPmEjtN8ewT
 +kV9D7NLRZ3RC2lAIyndYfklGtJ0MUteIc3w3nyAjk6bNBUQJyVnoI5PnjQ6I9HMYVs/2L/NC
 wdE+wWEHeDkpV/rqxkqQTTWpEbITJVfkeihGmhjf2nJ2bl37dWoVJgFWhGLapZ4dWlmhMbFe0
 cUBad+USBdP6nchFngul0stukNT5KkQM+ZrAvvvSApz8/rKhBY+avypslHT8nz03M6pTnmGr8
 SYJbhuS/slJlA55xntv6FBc0yH4ILTfDdhd63h5Ydbv24UKrAfcIxm8D7Cg3ewJBGNh7nMwxt
 QtpkBv0j/yEeBcGbkY3iB8gpljQjh1K1xXWBaDcOcvqtXuHvomZgi86weH65lZ4oq2XqP6nhM
 VG6BSwcD9l8p8zLuc2v+fWRZXNyaH/NcFkdSa8r0KJ4Q3yEmtbamDLexYKBFDC2z89k4+Dnrd
 +wNar9gKG//nARPBK5/NEooDzISgLb/Dej6RvEqZH/4jeVbUJVL7jLJHPbDYyyGKiuJxwm0+y
 ktVIC0sB72w0EIVBnqmTZPkcI7t5rC72I2wSs7n1cvEznnv7x+KHwdCUVQWxmwliNliILpy27
 qSD4ERD+va78Aqe3y3/DFPYlQBBSAp+gLDNttVj48vkoor/vauwfPfjNk//9zcQgLYG9rD+bV
 U8N7OLQY600J5yQy/1+pcdzfxVGGhFUz/i6BBNcExin31DXRRlpBmGUwpwKneolkUeSZ/6tMU
 OnPzLR2TJgRjqqMxnsy7oQDfp9IjOaAcjy3qo55SI7GNqZ6KW3yorjqzIAHGGzo76bfpjUBE1
 Gi+HvRczuU80bB4BWStZw=



=E5=9C=A8 2026/12/28 17:55, Christoph Berliner =E5=86=99=E9=81=93:
> Hi Qu,
>=20
> the longer tests are done, with all 7 patches of v4, without and with th=
is
> patch on top:
>=20
>                                 v4            v4 + this patch
>    my script, raid5             3 of 3 EIO    3 of 3 good
>    same with raid6              5 of 5 EIO    5 of 5 good
>    the new fstest               3 of 3 fail   3 of 3 pass
>    groups replace, scrub, raid  62 pass       62 pass

V4 has its problem, so it's not perfect. It only writes the free blocks=20
in a vertical stripe for replace target, but if a free block not in the=20
replace target, even it needs repair, it won't be written back.

V4 can be enhanced to address this, e.g. for P/Q scrub, if the data=20
stripes scrubs requires rebuild, the rebuilt data should also be written=
=20
back before P/Q scrubbing.

But as I stated in a dedicated new thread for future RAID56 replace=20
patches, for now I do not really want to address all those RAID56=20
replace problems.

>=20
> The groups have 75 tests. On both kernels 11 were skipped, and btrfs/282=
 and
> btrfs/292 gave no result, as my test devices were too small.
>=20
> Thanks,
> Christoph

