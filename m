Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749236;
	b=wlmoM5I6st9n0/98HH1fqEvsmn9Vo5HvuKPIT8EylcfCixmosv33xXbDimrT0lFlzRuA
	 ITB+jhp5wBht/p3KLQ1pvNXNH/KEk+vih9t1jV3FQ4p0GOI+QWVqBiLxFI975xFkVwq/d
	 bRIea1LK+CbhT1hFmKyPqZajIJhS8vf/eRQsanMMGj+dREEasicDimKaLX15dGzNJ+I4f
	 NhS1kC0lxhhoLAnTIsKXGq/l73eV5VOIe7aOf0519acOoikWZFKFaKyUCOEa18asXztYd
	 07B6QpLba40+U6/NkK9/9agEgKkB4CPNw6LQfOwnMur+3Cvxi2sqIgGq5DzPJZqwStw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749236;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=KoFaQACLltfvMDSX9aREwQX15AT6hE23CqqtFzb1l8A=;
	b=xC9FdH8jVqcDTu9UArmwnHbnlq3ps2QIxo8EHPq1YPVCyeo12KwdICOdhfqCFemHsays
	 UqdK+f4tTlLqrRzBv5L/LEsrOVPimpZ3VHX3iJTQTYyJBY0sNEURiqvLl4pluG7v6wvC7
	 4pWrHdcIQ9j3K6mdyXLAPNNa3iOheXXKT+6nCzdv9fRegmHNl0GS2H4JVmkCB4yrVLHQ7
	 pb3tGLwovvGHmxXZxyx8lkhJ+EcH/wUAyhhcdIj4h4qOTE0OOxxbSstY+CsJXn2PF02Q+
	 c8BRELibAWCpc3gI1+Unz1rlFP9ATU+zk24lVO4iFXkru+Qv5z+Irkz4BvLKf9S1wNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=IDoIKdJo;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAD3606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 20:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=IDoIKdJo
DKIM2-Signature:  i=1; m=1; t=1798749233;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:icVX+JgAYPgm2+HvnJCID1UOonCJ
   YjD6fVfc3rxM5moBmiYUmBOaZ5vzrgYzDNWY8/upWlpE/1V8jT45zf87AX475TuZqhXPFuzmwop
   gZ7TKuC5bGFiJDzjyvReMKNeotP9AyJmCkSrCWr9N4JJq75eKfDHPBRIbtgeSvHRlev7cklJsKW
   nhIp8JKegxVMN3QaVui3tqrtOOEurqyMN7UvlNVQJZ3DADXaAmStlWVPHOOGYivvqYgSxwWNrMp
   vsRUli4hnpPZ5wrwPqDm4v05upnExC44u96Cewjb+FzXEZ/gRgxmOl2nq05XsQIXOB6yH7oOueH
   ka+joahSGtyFvw==;
Message-Instance:  m=1;
 h=sha256:
   70hjMBW7PII/nC7iuqI6UxL5Z9WE/CV2WjeqChDxeQs=:
   5AdndExHocugNssF8V/v1zlj0rvHvaGPiwS7FZghLjw=,
  sha512:
   QMR6phKoZ6qpUvOaUwDB4gev34XVZRazFyUwfbK5tjxLT6OTOUa+BoIXhA/+51LfU+GDSPvhqkXzsP7qzweGKQ==:
   /scsDI54Ow//sJP+8T8JLy0n3GtcsVk3x3L9s/Oxx5liQGaNPW/fCW4roCDjRPSkLTBjMbk4G/kGiIUhiA4iYw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798749233; x=1799354033; i=quwenruo.btrfs@gmx.com;
	bh=KoFaQACLltfvMDSX9aREwQX15AT6hE23CqqtFzb1l8A=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=IDoIKdJoJRjEy7U2nMC1kv41L/oXRQKQL1acrYpmkTqkIL26bGsEcjArK4fUEMAU
	 ieWskCxx8sHB793CzYY5woTOErvxIdq4HkIueUfC3i6mSFDGFgRid67P7faGSre3d
	 EO4lpwdf3fCQhHBCkOCTEQOrLOF7eZqhz2HmzKv10kzE6jdXlJBdxKRUUce41gdjp
	 A7DLxIAcpp/Cns0fnW9K8nhT5CY44bXZdbVxC2qmGMsM2vTZ3X8dGRBOxgpoHFDfd
	 8unvjJbNPZxWtWjITpUkU7otujBBBXNOx/KFyglobaR/TE0w8TVcsHmCIs+RieAT7
	 GibzYlgk0syGhGkepA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1M9Fnj-1xdZgN3nh1-00DIAd; Thu, 31
 Dec 2026 21:33:53 +0100
Message-ID: <d55bcaa1-a3b4-4d7d-8773-c0021b4b4376@gmx.com>
Date: Fri, 1 Jan 2027 07:03:50 +1030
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
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>
References: <20261229125517.90320-1-mc@raidlab.org>
 <26440f8f-415f-4842-8b91-8ad548227d85@gmx.com>
 <r8S6AX8OOI-gzHsydA3x7DlIOyNrwwlGXv61IwGqz0eqcwRxFemXwQK6qHTe6vn1Tn-X9kTm7aIPnokyRnjtIM_HD3bCQywAdRyzNu6Fdig=@raidlab.org>
 <4da7ac40-1432-4ee9-9cb0-84590ddf8bca@gmx.com>
 <35198340-6ded-437d-8b19-2c4617ee1500@gmx.com>
 <YnhpSl0h0QVtgQojiGu9HEgXO6d1CTdBW7NF06Dl-YE0s6GLSyVTH9u-vkxBwqzjwS5BixdrCUkiutaV-ZuYPO4U_v1RxwTCJG1vc--ikiE=@raidlab.org>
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
In-Reply-To: <YnhpSl0h0QVtgQojiGu9HEgXO6d1CTdBW7NF06Dl-YE0s6GLSyVTH9u-vkxBwqzjwS5BixdrCUkiutaV-ZuYPO4U_v1RxwTCJG1vc--ikiE=@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:md/pl0tOUlgE4N4A3j4MXW7i/hrm5PZHp2zImxMUr5gJIw3b2Hr
 4a2m107xEwXyAJe5TXwxPjgaqciuzy1LIRwXNv6JYIlWtYuI+sj/SZ7b5qmw2/4xgD9GZar
 U+7Q71xxq0fgidVIclsZ5nrkIknEtNdIAH/ccOIcFlw/327MVEp8895bCpI6r6OcpHi75EN
 N58PBmV8k92umWNvX5htQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:CkdDHQP7I5E=;gyuucLR52uifEEldWU9A1OIgpfe
 ueeWVUGF72A73Q687kcESt/y34rPq7wma7aMO2hAp8ZMBr6linMEXj5rID2JikTtxOlP88a9S
 AmOgwvTAGRp8wkE1iL2IZ1iM75DQWTpj0pMSu24y3LVr+g3/KHmQr/Pkt1XjtSKmKhorWjeMt
 1AMAhi2J7kBdQqrFEjz7gK7+SCw6zXcs/MohyjI+wc679LfZjOGdjgFX17Pt+ufvReiWi5x1U
 cApXjV84GJC0177O/QghsOFCMVksKNLYGbpRjPvNfW8gGXVOfaC+K9BJ6d1y+BZJ/QATAwWVN
 t1Px70V8cwGSdGKbZeFmTvjGCHkYGdw8KtOyOREIWMGMMGXo4Gu2c2yFeFefp0+8N4U3GSwYO
 XSJFwTlD5cqdkQ9igQZTxrusYN8pszIchXpH3O2GmIdfgFcdb61Sq5n8msLhqQx4+ykWj7cH2
 vPUSuz7zoJ8hBW4Kd+O/YRisv6314TVeSFruGz/ILiJb+X/8VvZQrFaeIXkHz1PRO7ZIAYlH/
 L/F4I4Ij2Xs9jZ6b3uakhN/3Ek5ZhsdNoOxH4Jzdb1/vtBME3XSWxU/5Nwt6y2/YKBBp6nKeD
 zyJmYPm1IJtUH0mKDWyphOs/JWN1iAicRJPJECUJlYvhTJAeOAqRXX1UhJAet+79KrzwATrlL
 b2DYYTMYy8zEA4+tuyie1O5uqOwzEsULQBCnAOFdtEXW7W8iQhgD/nGCHaEWMdmHiNdJ0wcxe
 dnQqgbQ4RTZhC+1M/VzRB6hZE5Z+y4TT/0fn4WBSSB2D/LuFXFGcF1lxb+1Np1bEHvyLOXWGw
 Wz5J0csouPYVVxldIdfX5mxOSvSbxBFf4e7sopefDrjhxDNFoZBhB4IWxW7SF8en/miMYKVeW
 Mj94vOhWwcWanW7C5BW0/OznkDwq1y/Lky9OMU0bVVQZgJT16TcAvytZtOxk3lNWNIkHoGfTv
 PJ16FHcU3aNwqo5yrGMyD2V4Ym//mf9mWV0V7qi3G/knStxPh9hUkilWqJ3SeRhtBe4SAR1lL
 gfbm5bI1VGZ2hERgW0iSHeMgNw4WAmiFCPmWlJmtoQ4ZFbFcX+AVDZY8IHMd4Lmi3WtUO74jk
 UXycIAMavDiAg5MszIU8qkSBwLJrj4BL3a4sxSg7JwSyJg+rMdL5m9Qqbi6UM9Hu2pW3dtHec
 FdkIE4QszxLx3pQokFoGX2kBv5hyWXrs+LfV03g3k9IxyrCForTosMj01INXBb3D8iJGAtuu9
 XbGXi8LaS7gjg0q3t2UFwbQrnTNnfSJ77KHXlALIDi4Qwo0RZeo7esyKJFMQKfDK3S29gFuMb
 OvwisjNlifxJTG7ai+dYfDD0zhVk79u4ZhxsBklDQj6WKnXuEXBIaD5SKkJpU1ZoWA4HHcmtu
 MqvKs7eVyZKqd/GwtxEYj8cBip4ItEiwFb2Px7zrravVyZu7L62WHtQvpYCAo7TZVQmt0h6/5
 QZC/5dODvtYvHpmJQUmf2XQ6CrLae5uUeVc17mvyD7HoFL+x7/E8qeND7izDmlkrJR/s4ObCL
 vLlOGgJfRVbiPqUumhC8cUkHckc2EniohcPQ0qllaSy8qj7kJu7EenaPJLpttFo65a/w9I5I9
 27YFg7hBSxBouu9DjuWzQrU2563hkWs88ZaXFqd0BdiO7CP2Tl4dhftrJmiDRKsC2TrNhmyiG
 EOCxW+1JTvujunJTQw9E9PNExLc6qn3xmNGUNMtVwumpuAlt2duHZwTy1kOLNcR9B4fIDLkOs
 HNaoIo7b8jDCGD9R5RREq28PD1YolDMe2V4n5Hu7abdm2I6+GFFAGP6NmZtWxZxFDkuSXq2bz
 lTa5Yz7pBxkd1HK1cvRZDqh4Z2qX0jltkYdwBYdT0hs3mMoSfOzIxPTSH4Uxo0ust5U1P0YxB
 2XKfk/uzMpHhBajqQk/TLk3CzwdgD0r6EhB/KWPkUmVuWnmKG8irIGZ2kIfmKH3El+q6F/X2J
 4klGo1+mwulZ/eKUNTck50Jf28XxRYu6mJwFEl9hGSvF6B/0jHXOQHa0hAqhmXgvfl0XCgMPL
 0oJC3gvRNGhk/xspMoN9g2O5NtZl3lE2zz2H9e5DXlK54nJGfDsg3xz1VRTGab3uPAVwOwmxR
 V6p8E0I+MPXkZFTTk2p5+AchMAn+w9cV6UtEncIx+eWsZ9oKLGYM0DmYlEYt4TR1Naj29Lkb9
 Ml1ij4NsPBN8IX49UWHBs/hvfmFpNZxi7g/LPaiTXD4lrxJqSFiQtnDBNkOkcXCKuDeheUF/6
 thQI/ZG83iRYqgS72hRIZb+SCsXdD88cAMERBBOrdFxXnP82NWzsBQixcEmQDo0xglOZMULvt
 DcSFGh1vtch8OjqFzFJubn4s/YxqKI35ReTc4+x2NvwRnDSCoIAZQvFmoUyVy2igvDwDaz31N
 E6tm2MdeKITfjODJYhl/vL1XF4gPrISgtGJPOgewkmY+R0UhViqeGqCpm/WmG1o6NeAxzc09W
 AzMaZYGgsR8gSFZVt6xiFvk9LKBUqK7/8yB01ZUWaoLedugcsFuBiqHlsBXm6RoyNg49PdAkF
 7z9K0RHBJ/5yovBdMJtbRsUcv74SSpFgsDHdhg0ayFtNzNTk9dBRxJUEKNgVKGm5SnrhahSw5
 OIKhXhd6ZokITb7HECBLHdku0I89noWLpq+XxyUIUeb8L7DrJU7XZumHMQU/uzcN13nLhiN9B
 8Glc2A4S11/8ixv+Xef4p0cQaDjLhHpQIVuVHnF2uYbRQGQPk8TFKcivJ+5ITc5YvBu7WW7yN
 z2fHQ/gEModT/hPBXvVlLOmVGdaIp1L8GSsFUGO4dXo9+mpsSx0wsm9axdZL2OR6I4EvYqVaf
 AhLrSO/kCv6Zcg+8e7hxHi8IsYAegrLSOlBhtPYIHQ6RYTyMHq1jhe0xGPxKk4e/N0fnnMgPI
 iXKyfgiBLl/qoR3WRuzTD7z2MSDHoFTQUy8wbRGkho1zy5OCh4b6HAfIuEa/nM2QkQtb9z6r1
 Tg5N5uQSFYYhM7Jiq2yQJHa+oNfmbv4Mxbu+8zTEwrYl6t0QTzwteM0ScIM+RS4l4F6RM9cju
 3OCENQrJ/k2OyfxpZABz9otqo10IkkIUaW7mTyHNcfcqaaodGEGRQ3C4u7gejlxf2Jh4WtaAC
 z0OCZmIhXwhoidBjxUAJpGMF0ENN8qVEgdlZk74x1hAVsOwyMgmYafR97cFe7jCZk7VWkzkIb
 8iXraLdqOOFnTWlUK5Kua5uBAwD5HZnhwUBfoHW+Mi/ZUmciCcFcO94cEQuaAhSb4Lny3K3Bl
 3EsFGWVta+MVZUJvM9/aV+waaWekHl/XE/r4jZATdeqNIPewjM4jKhmFYh+9Xk8/825fCbEbq
 5AcrPTUB6A6yeiDEnW2xkVPdmIavGKCVVuavrijYHRPJcose4AIbYutkbEi05hyAxEN2ngHw1
 TM5WxEwKB+KN3/FFMyU6QdL54ZuW+/FtBugqNM1AHeiCzz7ZbrR9L0t/nWMbQbGCoTLPjuTH4
 QMLbb49Ry7vlXtZzK5KlVM1Hvb/urY2ie6skUNqBiJrRpjzz3q4uQadHhaZM0oCWgodeK5Rri
 I4xcFtZeOA+vqtSBBTUGCUAc63Q8VQKcgp1urCPRsDCJ7/IRwcB64Y8NFh9aE+5XS7FpMQJ1H
 2oVyFbi16KYe5fmB3M0ljZjkIgdyep8051aryiPiH4z3KLnRn9fOsW56YfzsWGbGWdmne4x/x
 R4Oz2acDS2+ON/yIKw4fvTazJm8j6I1+CYXRCRcfIoUd0bHZWrKiZYinjxlWY7jhDNXMAtbQI
 URC7Vum6djJrxfd7qRqvKWNh+HZVFjMoHM/JtsKBfiozQdwjX28e7+H0UdBbeZvYE5uCjXimE
 6y2edrX1Jiyr/qahGI1YdX8gtMfMrU+aVaMMRsZZJoe2hBEV6JDCsduIQBMIMTc+8+vIsCKnS
 GV5s60T5gnZi+oRuyCde9DJK2vstN0fF5vgoAZoz1yMx6QgQoTiVt9GQV+mrN/Nq3bCEpQn5V
 rxHFxa6096tCAhZWwOzWsx3gx7C5xstfhR1qusfB9AtG99a3wPR1CalJW9zSsyPUkiYVUpwxa
 3eBnsrE7jYiY7duMj6dW0d+Icx6N2JpFvpgRfD72DSIP/wFK/Y3FAhJxor83w9tV7VuV+l8wF
 /4dXYaECCBP4izophZR6gDUCJi7GPvbaJ01zOfc7SFYmmlfn/Is95aJwi7qz4UtdhvtO/6NFI
 tASUA/kc8DRjMkmcHqIIouOSqNC4hZNEz6BiCZJHeFP5EpdPxsATtwA8TBlkdHa6hZxXU+Jol
 01dGQOUO5Mfx9E0yr5EjpEt6xeu5vQq/VXdF01OcAVRm5VPNJ5bJwEY5Fs7LVOp4DSPQ5llO5
 +uGQ8CbxC9gOVsK7RO45QhfFgxXTGT1g7P7RdPjS1KoYjkT5kGU7HYftlye15m5/+2iLT61Kp
 1M98bqgYF+Lc0Bj83QJLkeKNdLDobdOhl6WqkNqc3AGVmUZ+zpqBQprdeDGL4jtbaTcliBoKL
 XK/qzxjhAG98vbQKNCU9D85FEhYtWnzLSD1VmDrzzo5MKgqjot5pd6rKK5WMXuvzLF9B95DDQ
 Fz2TcrMJZEyfj+RzmaWaKrRsQHu46ZHgOshvNpxU1fOuKUek35ru3Bc7lKVjS2coYBjAAG+iO
 pqz5kXvOUxy/lIaw0rtfKDlDJRp3LwKf6B4KNoUGtiAoYXL7ShHcbLwc730yLl8W5H0woqOQB
 XZ8eHXljwPh/tsGm6VqmRCX2jKkUm+ubZFkRQd4qRQKnPz2yY3z2yPHe9ZUxrLN6Ukr6o/gCk
 NdGiDGobd4Z7HOd2EgIjpp3OYS6JfX/Ix+/oqad39m8Th7N8KHiICTsFYgP85Dx/4iJbKwsUj
 V6excSJknYYTw8SCfiQ7nu2RJVvrGTBnEMRY306kU9m4b/p/gZIyYMB5TFrOnLYWcA/S5FrCU
 EwYf8kA80dBdLY2L2d8uKjR2pKt/AXN+XIrxkZoZMcKkYJ1wlqexOYamjklnV76M+Y54sN4Z2
 tJGvFlWsxW0R1JTmgaIJGgiQTFcUhCpO32MwtuZPztyouV6DwGzp4RGJSk6pU6LEtAtpYLG+r
 RNuWbXJUu/W6ctV3KMmiD9YgxOW1ttMeo/4vlkGVxWpM23Vr+GQxGLhMmPXpYISP6RcRq0U9g
 dhuyVm+GM4i5GkZpPBzB9RxLL+FyVpvP+6Pne9bXmaAsbaL/IL1qzMkE1rFIVs6+SmY/W90vL
 ZdSm1Alx1ek4HW9u4i+kDdE0KwtgQFefha91YKMqr2LBnOL4+TFNhLmY19NY2OzJ9iYCsxOxs
 3MuCdjUnuVnYjGTzfP+FyrChcql9Qr0EYlniYy9Ds0VtcKlj3+iNBdoZqn49YqMTY5sy1c/Js
 RzeVdO43OWU6xbYKilYRQcCHpB06d64nOy5ovTCctOQgYFalKXrIEyvVgrVZmeWg0Aj8QOXfN
 S2clGWFO9NUYI9BLzqu84cgnLSqANJ/VLBmvSfNCC6ccQySh5Nx37gk7l9pOGUCY1jXFVC1vK
 gPe6QB3o3v3/HPF8CfXN7fH3RfCbeOlTC05vzb74zk22cbvWm1EC+L9mWk7yqNhEP1dGRjux+
 kr9ixiUnkqfOSHipWeLBgDHE/gfRKvpgu0sVrc16Hv+oBPrzgMojblfFs0QvgttNxqbcAAswh
 i1q9e/yqEzfui6CZIZzgr5t5pTAuvKMO96p/GJn6u5ZMCx0/t9xCyOfQukTIQZc/LiHbzhBK7
 /JuSfoU52dLgOYMbB/o9SstNRSaR0Y6beXUDXObfNcpIKwR4aIPF5UC65ftBnPeXiX2IwQcyB
 EXCHDgtLwKOo7Zm/oOXXbuNnfVaTNeJR3vvR5iyWlIJURV/S4ITmVyH84tyhyrnIIlEBRMvcv
 flh+JV/G9wJlx5r4rExf0Q0RY8sytKFszYB0MXLjs/RmLCujWBD/3sT7TKFRsPtU9LcUXm31/
 NxFuk7qpltuAXKRkZM+fsnrpKT6MHO3+T9yyGR9jlFDVv7az6cbg6JQ0OcnCO+blH4AuHwQfu
 CMxO9z3T7qk33xuYrjex3z1ILJQxrPO8PShReQnEa3k0ulOeeUPl345fDNqzUhUeimcbm3a5I
 JZGTvW016Qa7p2P04F8me+Rw2Gl7Kv7vfIETLENIsawd3XlRInzW2NiCX+G7WdwHY7aWGXqwU
 k24YjZl9JIlg/Lgs3A+4gErVZthjedn7Uhrfxnna80CzLZhdGqBBtjF4tbCxeLKXS77sllZsZ
 mDyCps9TpmEcM29txebw+7iaVpWbDGAuRk9F0sPNdniWkBlxSifHlt7hj+thH0cltzTKXTE25
 syU2P/DgSSCx0/1jR9Iw8VWZNXZc68NsKT+ba05x5gjFOHeVCg3fCCSxAFbzdVyhD2mUTOQGL
 RW1N90PFOnXqqw3hEKFUhx5xncAxYUtDVBjcdILNVceyjR0pVmNcVuKk/vAyZe32errDCrVQw
 cYXrL7xdZXZWUvnZ+fgbkcCiVneeHiHjvvq55rAFUmRuCnFnTnAerLx59kQ8/YD6LRFd9P4Z7
 3aih6f+BRk8P/CTYD33ABIDGFMArGADfwZXODoJYdu+6s0QEghgmdASMTw0N64cCSfNz4Nq+o
 J0B5mZgi/ZMJ8eDva4dYLv/Ej6vjSxkwu6cdaSpW9TXrYgYM9R0IPECyWeQOe+Aidr8ZMcFmG
 fX7jo0vNgnEwLNIFPL7NyYBG3dF8D7vly1fHt36KynmZzr5Sg7L6lgm75mvCLapfVHHbf42tI
 UCjf4MA04K2MiMU533RLWdRHJpE5KJuAUqhoNT0YSYsxocIe2CipNJ2wF25vkkcj9PxAzSdep
 uCEttXCMljEDzSnrVdBdtwTL1LQ27o7myas7N3Fu0IhPLYa7ykX+//rmBRWRPftqmWBonKpE2
 iNancPTfPKaTLlp1xn1S4/tja13X58CdoBDznHCuBHdXp24KVWRG4QfJxHCfPbQyc0jxHVBAc
 yZYB2qpNrXFna23nZBXL0NPDEGL6B6BBqukmt+rxKySl3Tt9xZ/vdV2B2SO+e22GUINNraoXJ
 dfL4kxGA632OBrc4D0mdD/Rcs7ifeRryi2Sq8AWMqrAvihFX41Z1POkw+3X4P2/GgHvrArPxD
 FQKSyjemwhQMQagu+bFAMCZDqeqzl/676KJETwZP9d4CwKS95w5cInYpEaI7cqt1cb6A4ClKt
 OdCPTQ/AenjUqh1e1SZxfnBew7HlG4QqEYkHZwBKP+I6OOVI5Uvm1eOYRc6MMp4t2JU3i2dSf
 Dd3aH1VOApx8+A5DZINtTQtInP4u1wdfAaKv8m+/2EuN8vS1KdHZfolbzkolPQL8JzEhJit45
 g6R5FWZ7bmXlJDNIRyTGzJNP



=E5=9C=A8 2026/12/31 23:22, Miroslav Cimerman =E5=86=99=E9=81=93:
> Hi Qu,
>=20
> Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:
>=20
>> Sorry, but your previous example inspired me on another situation:
>>
>>                 Disk 1                     Disk 2
>> write sb     Gen 42 log tree X       Gen 42 log tree 0 (write failed)
>>
>> Then we fallback to full transaction with your patches.
>> But the power got lost before the next transaction even submit any supe=
r
>> block writes.
>=20
> Just to prevent any misunderstanding, do you mean this situation?
>=20
> 		disk1			disk2
> commit 42	gen 42, log 0		gen 42, log 0
> fsync A		gen 42, log A		write FAILS
> commit starts
> power cut
> 		gen 42, log A		gen 42, log 0
>=20
>> Then I think we're back to the same old problem.
>> Disk 1 has the log tree but disk 2 doesn't.
>=20
> This is not a problem, the fsync has not yet returned to the user, so
> he was not promised that data saved in log A are safe. Either disk can
> be picked at the next mount.

OK, that makes sense.

Thanks for the explanation.
Qu

>=20
> If there was an earlier fsync that did return, both superblocks will
> have log trees with its fsynced data.
>=20
>> I have no clear idea to fix this, as long as we do not have a
>> sub-transaction id just for log tree, there seems to be no way to
>> properly handle it.
>>
>> Or did I miss something again?
>=20
> As said above, I think this case does not need to be handled because
> fsync has not promised anything yet. Or maybe I am missing something? :-=
)
>=20
> Thanks,
> Miroslav

