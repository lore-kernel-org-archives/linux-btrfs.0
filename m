Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667333;
	b=4lvsBu35YOKydgHECA2DioTnwJFJUSwiII3KsfQ3DyMUAyu8zgbUB5wsZ6XBnUE252Xe
	 yYfXmTNR15EVRZN/zKdsK0CHL6+D6tkVsZSn1gGl+2GOkF5K714vDMDowOibYTIP4X/R9
	 aGKZXpStTCMucYGhgRsT3bK4T00SsqrqMsf3IW9VvLm825yBVEDMYNg0TmzSc//UzF2JC
	 BQju2/RcksTA1VdUJGrvaYXKoPFLUWcJYI6RP02HUE3NsLPNDCqI3FbScE49u/RrSU8sK
	 O0H6w7PoeQzzSbtPNw+F2cUqTukW/OWPUdkJRN2xCW13LWpqceW9kpe4SBkGsS62KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667333;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=wdfRkZDyTW00q0ZYFQA4GqKhgw5xQGgBowq6jR0W/D8=;
	b=bv529aIJQZvucVTZfvz5jFosiQbIzdF5oyI2PUs2FIl4zcyh2uXbv1nf9zNIR82hu0rS
	 2htbFyVhBc98n/e++srXiZ0OZl06s70Y1oY86bncX2Ri2DsGu7lscZRj9321EiWTgN2Ep
	 kKiuju8tZ6n01XP7fRAqZ1zLVV2TB1VYmJqdepmXM1R9BAVoP7mlNI4NYEmTEoGrYXOia
	 Cy8h/q5FuAS9nrZywkoLmHExgPovE1vxfwmOG+uWDZvcP9N/ZVupzAMzdQf834JgbxRG+
	 4AefrsjbJ5Vh3TPNmfSjYS0l0JhAeGvTZHX35lxnzwIpL5aYr48BlUGj9raUk539A1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=TKLzNiCq;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5426B606A685
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 21:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5426B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=TKLzNiCq
DKIM2-Signature:  i=1; m=1; t=1798667330;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:HHI+jnwxe8i25Y7LYZvJacC36QBg
   sQd02B+gE0nstJVD+cT6mzIJk+IV8dHSQK4VhekeomnwM5F/RY4l74meroTGsgJ/4Lxyue9SXGL
   oubnP9P6+7nJ3Hqlmzo261sctI1oKzAyNZCMpzByYNf16hFcLQF31VJt6W+ihDokVLMFPiItSCc
   DDkt/mLAXqvZ1914Vjz2FW9SrL2BRcf3O8YPmWPqH/3slSxs8k+ff8J51V+LfSVQbMh5UGA+4dp
   BPFqJbR2xkm5ysWEuuLJM6DfE6chV21cahAFR1DBiqkQjC9jx/YJS/bUk+D8I5kes/cWux0qYuc
   Tizy7hgJhibpsA==;
Message-Instance:  m=1;
 h=sha256:
   xDwZ7AbeHJ3S9lrWLiYzgM1Zeah4pc8IRpIpl3vMcQ8=:
   XRRM7bsRlzLdVefRwC670l90RReU6fDlDz5t5fEXxXc=,
  sha512:
   EwMMcZ2quq99GeZHmIDtyeD0Hha+h8ua1rHk0PunQD366180kU+HzfbSkIPrHusoVcLngisst/F/XqA0MKdPkw==:
   YiVQ/ZiHn9VCpp8zU9+eQ1g25yI/mZ3wdsOg8LA9aQ6bxONe6IrNseF7RGRtD2GxpG2FWe8kIyzh1wjH11/uIg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798667327; x=1799272127; i=quwenruo.btrfs@gmx.com;
	bh=wdfRkZDyTW00q0ZYFQA4GqKhgw5xQGgBowq6jR0W/D8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=TKLzNiCqbN6d2EiduiVhd+JVgOGNXaOLU0+A3a5grOpP0cJS96qaTaeQixwzYUv2
	 oUZtuorSENNGm4kWf61tjifbSqbBufxfUFeYwG3ErR8vyinhZPsnnUqbSje8w1sF9
	 t8N5SG8l/6uZ+eQv5MkSBQ1BuXTod9xODy9SdzBQoBv/JwUTp105hsxdgIM81nSaE
	 tTQ/LZis5NA7i720hKAvyzvOX3MTspWrty4zr8nsAhYkU6KR5j/KF0ySAMOTfHw7S
	 ub8Gt1NhL5/YKOjHCc8ub+kKbK1f9E+kM4NZHNEeOvaLHHVY8rYNlruK6nXUGv1UB
	 PqviH4m9dYPjf1UKAA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1Mkpav-1yAtIA00Rb-00jDqb; Wed, 30
 Dec 2026 22:48:45 +0100
Message-ID: <26440f8f-415f-4842-8b91-8ad548227d85@gmx.com>
Date: Thu, 31 Dec 2026 08:18:42 +1030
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
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed
 superblock update
To: Miroslav Cimerman <mc@raidlab.org>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
References: <20261229125517.90320-1-mc@raidlab.org>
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
In-Reply-To: <20261229125517.90320-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GzEJALh1VFFDln0wpKEff9xjQRFCcpHFJasrAREnEJJoZ93onnG
 1vyI16utu2H4SF6zcl72Jw+6qJaNfdfz+tFfwJlRv/IQ7N84viVwgOF2hfVRSJEQXK4iwMJ
 EBA22cohexZmmcSQjMED9uAz4fXOjTLkMc6Zztm2UGTrCG4LTJ53lr2kULrC5+xwI//tYtC
 HwrnpeOWTKEtf95iqv7wA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:xIiRRV2vnEg=;veLMCpNweDObVJVCfK8REiaTFO/
 MNa4wCH/zB5GcfMSJtQnfaiU2SUszzL1+U0GpHlL2vLUSI9cBvIY9H4bxV0kZJgkFxcl633Mn
 BbClp8Ywysoz5I9wjri/RR8kEziOVcIvQ5Nc7gbntEHUfxjAeD1jUGZDRSqtwpH5avqpHFlgJ
 R+qDBKN3wZcFUTJ+Bz+PjdpHk9WzXfRfDpXS15Lgzk5BoSnqr0aOGD5Y93HUYGczLpeg7wHe0
 18WtMwkNUTOY8uVpt6QEyi0ap6bGpYeBIfNwrBa3MB2YLBUKhLaH0vZUmJ1NddP3V1g0ftL65
 ZyCD9CSRVTC8WUO9f8+UrRclfiW3lYzMtrTc0DEGhiTqrsMywAD8hYOIGUTi3pUS9FKIVYV58
 KZp5eESdA2VW0U0xNUGZ8acTJa/wDlwbLFr+PGH1gUaVlO6r6ASNxFlKAhAoFq2N1PVU4tyxf
 jl0jaYvtMjGTFao9VlXrqFiYkdJL0CWD4GYyQJJwdj1gruZQF4NGdfQD9D46vkF9ABrU/LBZV
 tPIuXFyADxXSmaAb5Wo+M6cKXVHMK9hOY0YN6xFfxSuASXOo1lagFzjbJ12yeCA3y6ZY00zNe
 8vqSCpIF8icm6aHIejnJiDmOilhyQo+6sfmNuDVEQEiRy1ceAsQr9oDa1YUbQaYMtII84H+eb
 8t3libLzKG1CK1DUzHtwrhlrGP7oHhcUOCI59AOakkc8H4jdwUl/4yP/HhrS66ZyY14c+zQer
 /uGwdiIXvysMcTS6IG7SOP6cS/frA+egVJ1+qBAugLehA81uRiMeHdITJIDq+FnqQ9+OY/zJ8
 a0FDqbSEjBj5kID6/rFflpKIYjP2Nn/rf2s3MZ+ywVI0Kud6G/HZvxWksqLpSeT/KgKCfEXnN
 9y4guZgMhlGKOPkFbesGgrcEP2qUzNTcAUsr+peSKdMywXGGqroh8RGwFElL86TZMbFPm+G5X
 K33OmRAvxz3sHUNH/+cQCWrIwC62x2bsJ/v2NIGNFaT+0vheKJ34euMNVc7/j4ZcYw4jcoT/6
 /Hjx/Rer1j84iVcccKwffx6wlUS1l7Y71r3CoWAAmO7/svp74lf+Fn27BCnQvM2aMAuAO2zvf
 CVy8Tyg6kQFoRXse0XRva4a69Q5S6KXrSrLbgJ/SoxiQfJ4UR45hLPBmXEKMMAfPziCTgfeZG
 8Vnz/1G1FyGJino5Zq5CklxdQEmMsBV0VqSnETytK2Hn41jWlYMPMT6q4lqc2DHOScPu1CbU9
 /qX/5XUcqLu52k9Pu+ZuyMQfycTS3V/W1ciVFfQAUmPl0VVfH/SjTYUtbchsrNLiPAYWrgldw
 bkD1jddqSMwuyM5xKj99XV1GwQhlAWYRZz1lDBxNLxY5M1Cg0uovwkGymXn77x4CFdIvwbQU3
 BDUUKv8OvX0FtijeMMlZOgcxAB7AdgdtnfNyLSC83K/pwdPNNIFmEHz0TdOeqJTSpcA8I0+ZF
 iWvk0lqKTC268ZL2QUU5cySyrs7pCQ1SNSBnb6R5PYrXEF+YmtQ2sEbp+YZ+WZvxaHDknvb/s
 1IAkN/r6EIynnkrAtT/bTVpzLP8hbiwVIXYIzlaHteLTKKwdd8MdTDGTa7gGTSJAYKKy/4t7G
 zRtk+938MWlDXeKUHgBqttFNMGsW57T5dNmoTVS3S3sf61OwPP9+6bzPOgOsEKeUkBHtXt1Ed
 9NUCJts6WtTuyS5ix4VteMJgkwfYBmqAP/GzFf3mLXIXZ1fLhKbng0MI6WIu0cyrh3tPFrgoN
 nb7OalSF2QA7tf54WFvFZN/AzB0Mgar56zQCKwquhRT700kERlryHJux0uvVWMoJ6m/9/X/o6
 VBtR/Eb2RCFLwUKswJR8+QFB3eQzKw4Yr7r79fkwWcKqMxiq7dsNnDmbskfmZByg5MuiixFmm
 shziMA2eActNmBvRfzuo3+R4LN6OwrzJclEeT+Cp/O6IFyHiYCnCUtYPp10LlkRLopQwHyxQ4
 ZFBByABHRfKPjJSOPn2SkYOBY+4LDlMttxgWSxK5M2VQEZaBNtKuNOCphW1dj9tF5mL0lZDSa
 a8YZz6oBEHQnQB8eh46ENZhGyvfQol2sT/sX2okFHgIgRs0Anz4kPgbKJgioOupg8RrG+r5qL
 Zflu9m3KKJPeGRtdwo7oyXsKVWUI4sY3XxqomBZAc2378k43eRmLCSVoCQIYON1bLdnmFq/qd
 5Fp5vCWYH6yIOOm/AhQfbH4OTm9OaKYalpjHOe0TcYniKEYpyA6q57f72rWzYURPXduTCOXQq
 JZm7TQldAR8HL9w1NGDK/QUMoZhge9Q7R0+pgvs1jWVLrtwVcp4HAxTyKavVcvXWTpZsO5KzM
 HJY7gaQCsUu154Z8AFYEyALsugDMSuskyXY6+IYOp6BDFXCSTQyuAuclebWY+FanGdFRW8OeA
 m7K8dnkrq51qCltt2L+ondEXYuewz/BnDwyY+as+62mKHcnFnTuyJzfzM6jWkoQeJgrrm8gSx
 YoQFAgc5lwkqJaJvb8IymTCfMdlfGqjZ7llc5Mh6+NUQ/uAOVrZWFmXCpn47rHLW6HbW4+lky
 PgslqtawLCgWnEXpqXVAqmdlvfp8h6/NK3vfbHM4C2/XWTt0W78SQNZ9LV06X6djtviou3OQB
 V5vawZlmpMtYaKfKBIB2uupKcmgdAGBt+2/Bo4EGz/aPrh535mNPdaHT6QGoiipC8U5frF0j4
 aGo0WzRt5/Arp/0E3vzw9fQ/OuqrtW1LlQhGwoj/l1KfCnbo2vSeeb+RUCb2ujyedRJI7vsXq
 dBHD7H3qd2jcnsJy6RAmCC5/VvnngDJDXY0AiDoPtNE5ALt6doG0IKxBSDIrUW6mehu6l2RSR
 q0ocrGaZBj2pSe9yymbw6p2aqCEOaOYs7Eg2ssrN7/l1Qv84TOUo0+iLThLWLA5Bt9/7Ntbov
 rIv+s9ibpOLYZYI+qJgGIkExvtN/10LzaI/+bfENe2w7qctjp5Bc6U2e9nD6E47eRrhG+9hcm
 GVmY+zLinDu5yhihlfVSd8GMOv/zPh9D1ub1yQrK0SXZe7bkUOkaVjzZaenG/TY0Rl+pSURIn
 GrBdlrTrClEVS2rcW74bQr2Q6zPD1E6V/OHWr7Dfyn0qQAfHA0G/MU29QRhWO0tutV4E9/v12
 0Pq0S2XvjtU01mV3PsUqefkf+qc+SuP1Rwdcut/0vDgaNThSXk/3wUszorIYSm2lDJfgne9Og
 Hnw+MeAiAGYACdCBL0m5CIHKkZcG1LAc8W6CyY7yOvgFMIbUjzEge12d7UWFBiuRWrxaltZeG
 rdsiMO7PWzbp2QckC1d0LeepgsejJyP4IVY3i70uXRiQ0F5p3rZgT6UHzdjyaFLsnBljP3E53
 73L/kFKqz3zBAjiy2cDBAdRXB1A7U/jjTiLLLcE9Kmhw2+hQ7ssODKQGqu3WK5xEvEztW/F98
 xbm7aQlNCC9hm5ioRJWBhMb15lvhji+NezjGzyF9qcRqyrQ4uZ5vde00a7yo3lmYp5ufFBDSP
 3KVQ/IFTSwJA6JYmcPSX0sUL40+w7P0RSABzzoHsXj93VUxwh49LptIrXOZ+QL6sfUoVYehVm
 th+dhxCt4IyXE3F3sI81bFZ6bNemYDtwHzOEwNhUvdjb0YE9euAOCz2elSh8sLj4MvGSPJleh
 1DRU/O8JAIDmse3Vz0SXoRQJE2qzZSS6pdc3CcunrWQ8+hTPrfhWq9ZlWTztgwjQzAGaBOdL2
 cxADT9juqp9Oxkk6sT+K5xOsW1jNHRIpT8kRHmpS9WHspEKoESFhtfZHJ/kQo44NeIqoAp0TZ
 DPbVQEkUGO9o5iE50cHiocKJHAU2F4jAtNli+kvgd9JojW7TX7jW1YTNz81LJTAn4fN5iYsAl
 mtBNMN2bkEyzTd1mpUm+Z5HKYwBVcn7aMJcC2o7WKI6ZQr5viFZf85n7R9MqHV2HBwcSppiof
 w4Fk50LrHkXRUWVNYhNVoBH9Yd2hSPnJVCETDLVJK/wbEBtezRky5X/6W+LPghAWw69YnnnQT
 0oV9TOsidIy6oomSeAlOrl7OaN+BzXze7LIx9KnBDUINA7Rq7/ag3eWWS8XFhWY7k1CBCJUnI
 FgGBLW/jAhp95/+1/Y7BBE3euAw4HQO9z0lfBuYJrzUIrAqNq9oQJrsyWss06FIkPKEOwsNIm
 iUSjJG5Qlr2p2vuA90EXzhJhQOR+ylYJt1z/xMVJ6c8W2v6lnE3t+RDezDuoGSfFANcynDhRz
 a+b+mIyVUbgsa4Ll2aJimXE0hj/hTQIsa8eRlGXvZ0SM/TVKdwOFeehe3xyHtHfutDMZnFhJS
 FHw0/yfK/1YwfyePi9eWRFn2sprCO4IJPX7X69sVAvuNKpAKDPMQ8mTLJwFyWmCncmmwor51f
 1hQzE+jWd+t3Kve8mlfmPtZYESmNsSYAR0Pvu6jPXp+gYvF3TXDYVOvLl9lW1m+aZb6aFGESp
 Z6jHu0HzjbBVkj55RHXLAEu8l3nvQl3z+Y9iq6EU/t8L0g9sTEwAjevt7ZKdAl2s1Sye1aPwz
 TxF53xC7u9PongSUSxQrfYkjiYZ+Vnkf8YaoWIxjUz5IYByJE5gYbCQuJfgGtGNNsJtcItwrc
 01K7nlHOCKR5qYJ4g/7e26RnBjoOjFam95DtTn7lytksTKv0CSGYUxBQ3kPPy17jbRN6vlg6l
 NhfO6m4uNn5qF+poCFBeBUKndS9WqOBwe2AFFp4BA+8eCKLlJFlszZC6vTHuqV2eX4LWCt/a+
 Oi9NO96xE8jXySIQ5EzfbsRCygrdx2vuyrDBD+fL2TgFSZ2avpsCqifPIZF7wN+rFjtP0ZmlR
 5ZrDqKDPPmijfbb9sNa//R+w3FEaAZS+zziyuDc7pZgBflIQmUCGSZ5lR1L7CKSFH/yByVvtS
 5/laaA3s6PT/qXZaDkjh9iIqIPdKBt9+6Ic75KEwc45xG8aiadzIlDuf4E+UdxPnlLz4/ki0Z
 zgQKXYyG+ca+7CuNcfz+u3+OWRRYpKrN7HnXO3gGViIyh2sKsvJgtJ8540J2EYNh6qeRdMH+O
 3h3FOLSEAU3erB+pTiJAZHoh6fzYnslKvvAc2ktnBuSwP4zLBReVf2WEVPIWOmVYSlxi4VtB0
 sq7stiB3eBCs6UD+ge0a5i/IqEUWWwaXeJrJzs7719k/Hgm+vghy05OF9YuD0X4NREf5BE3Vp
 FZLyVcnCVRBCOGTVEWiR/Dwsovv42fnaNNvs8vDN1mfsYbZzBBWUOFHRlH3/k1QmhdftwLc0h
 lxTU+A3PCQoGcQxxKiIAFxxE6drDQnsdup2g9yhwOJud4vjk5BmJD0B6t4tWRj68WLi0nRwEs
 DIGEFHe8fZ3rkrXt2vf/JxBw4ytvYM6YAkiW+Mtb9yrQecB+bqoNk+HwpAiij+Pn/srx1vLMx
 XERh81Rx5IJ0W9IFNyCMgFJiWSBVKPRruGAVvT1CjNr+D3t6J/yFZGA7syIWgt93PFBZ0Fhyt
 o/CwgViBKI3roxewCoTzaPInIhhrZX078GYsr4Dk1dhQZ5hbF4vrsNOxXBxNhoM8RlXm8ZYY6
 K1yjq9yi6XGNcfpspNFUpljFzWYHItF4kP+Rr9zrvYJMaWvlqiLPNbiteEFX4ZraFsFi3DaeY
 U1tJavRnOOWoNpPQe1ZAMkRI/RWbr3RI831DNeQf2QfB6GrXm+e0nagBBxjcbBS3stIYXBP1p
 NuIsA43v+27UPJWRE9JgFsLKJnDCb6yIShY2JvtyTdgybolQ26AGVbuyB1y2JwuY0S3LcnktH
 HaEpqFZxP/0E8cy7bSBHLin7nw1RGaNfLVB9LZJadOmmR6yGoXVtQTfW/fAJcH4/10grP6S0n
 jYYLmVGACV/XT7X9074sIJqmg5hlwZxN0stD7qsL8U8KMkYsoYc9Gks7VL3IipsVKkg0/QdpG
 zMOVZYpWRFnCNP20qwBD9nGD6AV9azLRqV56+PWD7AAIyAECIqteh1zUYIS+VFwvb7x09B1Ry
 CSwqdTAtYjPiaz1H95ppwodOjW1AKFBDHK9yp2lG57O44zJPEXpbyIh45PoJTw8bOQsl2W22e
 czgsuTNAlJXVZruehJNzkzAXqPA4y1iq+dWY3bQrUXwBsoIWeLiYmgQA+FcWh8PFoh536doo7
 oYsRTpKrcv0gXDxd5wB1lrcVtfn8Iv46VWbADNpFvXdYGpNuooAyzk1liceaB5a86+C+0k1hC
 oVgy/v/qE9cgi+MpS805rixwn2u3JMsreBh5UWOIOOQsZsYrb/RsIZ6UjxjhYzmIAx239XqGJ
 6RqjWXvJttB1sUAUYQXjkpVVCZZGgd5w6vGz0jrw4cEH2Uz+rRmbFZSA8Ot6Q05+goPyrif6J
 H9e4C4ktGZegruAcCk68K/+iXTwr9WXTP1rg/uBwy2eHew3yP8sU1DmADHrA7AqqdFPyQsSvv
 /n9YFFFg/RFnNrtSjHv+dTCA5JRJLyIO5Mp8PvOSwkfOozGeuRtnU74Teb8QJs07opGcbnRkF
 pRWh4jZtLRL0uJ46Nta9jh/7NghJ6LSr+RWSWh7lk8/Lc2kOkso/9Ij5GVwl5rJBfZaeNOLH+
 ILhcCK3CY5UAma/6TZRCmpYTfvQFyvxnNsEfXqVeAo1VcSRA4VOU4kDlRKY9N94u3JiHf5TYT
 o7y31GbZ90NwjWXlbkfaoU/BivjMT4IhCHk2h7FhHMALnoeUGW2iHHtrQ0NYjHs3QYTj8j1QP
 GaxEyUm9In45P5XFKGbVICqS0aoIBEEcRErjqcQxa1Qou1WdREhCbVu9zhNd3i/qHmxDZVVAE
 0PcUc9Og1y0g1b7Kiv0eAwA3pxUmMpq+W/VN5abPdAqhuptbg8yNHWA8IzqeU+ZOWSqGXUblf
 BmwEUMBjTaQqZ1WDQccU/uDC4xCKTRJMd+hGZKLP+Bo6oALcFzvANM1NExYuacOEM2BOF5D22
 EdDB4OuV1XasCluXzSKJFlHxdiR7GjzTO7N7WJTeHmBwEL81YmoqWHdrG+wwUNbhfBa27jZNp
 tky5FUf7xwEE8EiKbL6y0xmt+suX886HyP2bwe/xMaNF1hO8Dt8AJcZlfboRCr96HLePGeULE
 HoUD7Og1OCgYZpqAMwTcbN1whiihiL4qi/HEL1fTYsjbaoaNcSOScFNWYrsUXaCZNOVd8+xMj
 j0zYvPGpY2GVb+TYtbiB54z92S6eWmxieM2V5zfxpCV53xPhFDtevNBCsSxHjnlLM529XYnzM
 m4fTvnTENcGdRt4yBMh9MVtsdyRq3jyLEwQxCdwrRxaCBVAnmZpQ7v6Z1dDj9mFm8BNGV6uRq
 HlVUfHUozwubOGZfNIENYWDRDJ+RI7iGC/fTCsYvFk40f7rRlfrUfPoFkeirr9Qja3U3SRu20
 bHQUxG7/i913T1z6VMtWX+j1



=E5=9C=A8 2026/12/29 23:25, Miroslav Cimerman =E5=86=99=E9=81=93:
> An fsync updates the superblocks, but their generation stays the same.
> If one device misses the update, its old superblock looks as new as the
> others. The next mount after a power failure can use it, and the fsynced
> data is lost.
>=20
> Patch 1 fixes this for a failed superblock write.
> Patch 2 fixes this for a missing device. Sashiko found this case in v1.
>=20
> Christoph Berliner and Finn-Rasmus Lempert tested v1. The failed writes
> were fixed, and both could reproduce the case of patch 2.
>=20
> Both reproducers print "old" without the series and "new" with it. The
> log group of xfstests has no new failures. This was tested in VMs.
>=20
> Changes since v1:
> - Patch 1: no change in the code. The reproducer now uses dd.
> - Patch 2: new.
>=20
> v1: https://lore.kernel.org/linux-btrfs/20261227024106.2931963-1-mc@raid=
lab.org/
>=20
> I used an LLM for help with this series.
>=20
> Miroslav Cimerman (2):
>    btrfs: fix lost fsync data after a failed superblock write

Firstly sashiko is still complaining, and they look valid to me.

Also I'm wondering why you didn't go a more straightforward solution, by=
=20
just validating the log tree bytenr from every super block.

By that, we can locate the device with the newest non-zero tree log, and=
=20
rely that tree log instead.

Furthermore, if there are corruption/crafted super blocks, and their=20
tree log don't match each other, by doing such check we can reject them=20
and abort the mount.

So is there any special design trade-off let you go this path?

>    btrfs: commit the transaction on fsync after a device went missing
>=20
>   fs/btrfs/disk-io.c  | 12 ++++++++++++
>   fs/btrfs/fs.h       |  3 +++
>   fs/btrfs/super.c    |  1 +
>   fs/btrfs/tree-log.c |  3 ++-
>   4 files changed, 18 insertions(+), 1 deletion(-)
>=20
>=20
> base-commit: 754436863abe146dd852b2fa22f12df71b07a09a

