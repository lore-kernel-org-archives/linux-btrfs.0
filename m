Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016421;
	b=fBJTOl3C6syo+38D/U7JM2vZ5DKDf2hRozOIYO+IZVeBJDDHYGkCdTkemqZK2T6e07uM
	 wn4PcfaO2/ABoZr6BTOilS0bhAqxBxc88etSFlSZup/jVjZIzZhGSASy/PyGZ42EKRto5
	 R5HetoUTrp99qPH7eu2GLzeCrru2St0MG1oH5ySX/gchKxxgXb8Li7FvS8pvWeUJzGjSJ
	 J9rZQmT+1kr9wAOnDclZ3ovlZjYov2RVMYWTXVRssZmKiePRLNAM/IlB3dFISDWmKIKjQ
	 CEODGetHw25bAntGnEh6Wa60KFaveQ8+L6AnDMFn4GZJ+Rbuv0D7pLZilH4a+vDadQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016421;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=/Zprs4nrnnocu9oysgEjo1URc5daTCjl9fa7qV0z+58=;
	b=gQtdEHuRvJvakwalvrM+jWOfikkGwhkVTMsjJhMqbuJTd1aiHypH15cjfG+fxlRq+52P
	 wlddfumtAgLS9s+NtlcAI54mVSUqvMqoyMejsP97v9NVViSrVPrGXByQh9aUQa9RabxJz
	 ZJ5LbFCMm5yWFQRZRQUt7LqdKLptRJSqp9o9hD16jrVW7y22vXArrx7molUONStMS/mLK
	 33eIjtl40cDNETLxyOwmsUEfF/DFc9jNl/VH8thJjhIzrZ1qG/zJFNnZhLGFdcHh5EOQ1
	 Dmwq9M/tI/Bq4v4CRBmLVhu9886fC2SVQn5IUfDhQRrPnm5jwS/kK7QQ4AZRPSHIL7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=JV67qmLK;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FAA606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 09:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=JV67qmLK
DKIM2-Signature:  i=1; m=1; t=1798016418;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:dJViXfguEz0MF7Dxmx+8gdq1scyn
   nNOLZbqdybGw5OUqqLCQcZqY/z2EYczPUjmTq/nzkFIulPLDYxAbBSzd1eonpsAtOZ666M/5bSy
   E0gWM9vRkAZ9xn6npgH7AUKoDloCukiefEbJHAu0b9LQeTgRnuo3GoVCDhH5nCkvBJKS11/pXDR
   DvauQ4wABbIVAMSHSX84HeWqei8t67SrleVEOyfTbcmd1t+aGB/XPWjuZNuu+ek9ZtlZrILF4kt
   gxDXuKOKk3w80KBEyItr/OBuk8ZVe/xhYUJvM6C6U0aJQAaBdjYUm03V9SZZgTo1SPFYPQlCDDo
   /zGYJWj6WXSZ/g==;
Message-Instance:  m=1;
 h=sha256:
   JMAdnpw0SzppJrion5BBIWjKfQhvOo33en5Dj346Hl4=:
   /Zprs4nrnnocu9oysgEjo1URc5daTCjl9fa7qV0z+58=,
  sha512:
   qa1+2mMaANaL2DgSFCir3fHDq9tAeUb6ykAjJk2La0I3Rr6G6HazfvgK/cIAbdIGq4p462a2q/W26LxvHG92vw==:
   v5kQBMauRK5M2bNQP6zOLaPMrn0VXQrbVrGhASebKjakTH+jhdRgCJOrSsdLZYpO6qXdqwaKT8M4QBYlWGthZw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798016414; x=1798621214; i=quwenruo.btrfs@gmx.com;
	bh=/Zprs4nrnnocu9oysgEjo1URc5daTCjl9fa7qV0z+58=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=JV67qmLKrD1cFKYBq7NnV+TDZvl4xHra6iEF/V9Z5U0MAruAD0DKGO0k2GuK8W+V
	 T2txFm4QLWv7CCX1JhopTK1Kzxv3oj/ZVK6lcZJd9yy1qtZtYxaWHKFCBxMQBlGH1
	 CjCjJx3T+47VlRgifqSz0cooaZIJvyEzyzV869gICfjhmAgLjpngyE0lEGfaQvcbc
	 cHJ+zA8T+K12E0JFHbXIp4wkBgnLuTs0zHd+6quS9jm5T4a98CUUtpFMbYQxKdjuG
	 HNmZnZ24lywkelkKnyp6WS15Z5I3Enm7K9X6W/OvEf26hJtdw0QD4icMiZv0cEwRO
	 Ca5QXUtMZQXyL7rfLw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MmlT2-1y78Rf41aA-00aonC; Wed, 23
 Dec 2026 10:00:14 +0100
Message-ID: <7670be31-6d89-4a23-bbbd-6e854008dfca@gmx.com>
Date: Wed, 23 Dec 2026 19:30:10 +1030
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
Subject: Re: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on
 dev-replace
To: torstein <torsteine@gmail.com>, Qu Wenruo <wqu@suse.com>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Christoph Berliner <caberliner@gmail.com>
References: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
 <61e37b3d-6ced-4f7f-abcb-47d61320d71f@suse.com>
 <49fc961c-faa0-4b84-b4a0-33119ef9a00b@gmail.com>
 <82ede8ee-dc3b-4546-ae13-36a4574c56db@gmx.com>
 <36a8fb87-d064-4ba0-be6d-2b4ced1b137b@gmail.com>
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
In-Reply-To: <36a8fb87-d064-4ba0-be6d-2b4ced1b137b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:PGEBaFGO3O1uVKS2ZU9ljifuuas2n+K7FRqSN3ZxH/63TKZj0QX
 Oiy6ykY4J8kud24lRCMF9TSTGZ3ccQcY9GCorQzaOH2JXoiIcpjSPq1ryU4/EAGcx4elp5H
 9s4XMjufAbwTgu7hGzbmszsVPs9ZZnmc90yc6K3k45vlu6w3j675pnOnqcKJ/UTLWNIGUIK
 lKvMhMD6BIxSDLt9lNSuQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:m2McU4FZ+t8=;EBDC5FHZNB1pe8UMLKxrGEK0dKy
 YMQ87pnhRf5jAK/iZVK+6pyvEjOgoACyCjCmt+u8av0Dt1tTAB0R7x3h7uMpmSAVzBJlxXg9i
 K19d5mIhSS76/Ebxo2uLMuKqDfYuuU0gfzH/wX6hPTAlMdXfl5SnRJ+ut0HW8DFwJ/ql4C+MB
 SwembKgpCzDOcsCI/9yRCkJXMH73j8/ZiK8oox59Chox0cPp+D1yKhfzpn5XZK7LUdOuekjdy
 fmJ8fna8iOlL4o4TyxAM4JwTw0SwQznLN7JkqA2M7eth94s+m9HdK0QPYI8Jf8pSIoMiP79I9
 VMLqDS2xjQQHLCzbfOZ1rw62qnk74o7i0lKz3IZU1paQJeogTR7FLDLRx93FwHfKRNTGafxIl
 sLwSktSdZPp3kWjNtMCeu6T2IzN7uAql+e5wC8mRsFX92mxPjz60CEcK4njjpGgt30UE74LL0
 db0GvlipSZ6C31JulrZkdCHPq0bWUAfwemlaVDehPFdiYchYGP4c04YXxX0GNbR4G1o/P15A6
 lo8YZ5DwY8yiQ0mgVI2D6F8pi4mVuUvV0x/Yx2XQvjDzkI77rOcEwXBviFCDlHGlomRpXr8/f
 LfHYq8PdCvV8r3b3e96IpZKwN/ESq+wB3whmDDDrez7vq7eXmwQ3IRSLzdWv17nQPwr6Iuokx
 M4+09RiMt3YMIK9FZRdn4+GpHBU65DgK2cUcUbJTOFfsIt3JS+51W4xBinVLFdYGp9Qt9eG53
 ngM1tQT9m1P/M4xWxe4bHMjWbifaH1Kj5WDMNa4mf//y0q08CgsVcW34gKDkMA720i0jCoHoK
 BDYTgg550vJI8iFOGKgRFV1313FJmlbCXfX05CNBdNtNJdyzj+x07kdJQ5rZGEPH3kRf2nKYl
 6tJaUaIcUwqkwIzkyJc+IDB1hQfbDoV8TlFcoN2gfriYXhirdgzUlbQECF5qAE+JllcUZCyEe
 mde+HUZTGR2r3PopEu9hHR1A/DM6EyGGD5a26t52f9DT6Mi3VyGnhttRdC2bDJwt33ux9p+eV
 Gw0k6dravlnvQYYzHxp1Xlr65KHU+mUNEhVGc7zcjIU/McDAWs9IP7QEqw+Pk4BCrR0GDGejD
 0zEFQ/EfECsfs1dwCIIgBxhbUGut1eE8OVS+bNF2tfwig7/1BzL6tV3wGRDwJn5OeLXod8HRi
 IJCkrPtb+yeBv7RK+Yue3Wcr4miaC+j2Jlmq/6mH1za7CozFeHLwOh+U/O2Ka/roQy34un6pH
 U3P+W6ocRFa70j1N4GAnDUO91LRcTUqdn4Wx94vrBI6zId2cIAmL5TapvIVJXiVii7CoNdEPH
 DgBrGNy0wnFeazAyzawYi2nh750UCnyvLw91XGxZB88t5wlP2glY3Y0QlSzkrr1HB0q1LmRh/
 ACZ4yMNYttqiMEUv65k166RUK2nxcKZcnXHNx0TLrOSbQOAKSdFaYCayA9AYnFou2pYwR8Fl8
 2SCPDR63DENNjDo0VvKedjtMvHEOWsZjBXKbb8gdbgmK1aoig3ZGLQh9wCzWp5bPueBnLQSrX
 l0fS6/d8wawOmvIp8QSraD4i4KoOe67MC2EdcoTT/ooO925fMficnYZiwv+3zXygUUoDTtCBL
 BsGGeWIvDiwD4+Kl1cleRXbiOgY0T03QLjxEqtYSa29IdOE0R53F6tu3mwJLCQqPJ/yaM+HGX
 6s95dEaGi/VLjVpesVEEOVO5mSW4krrvk70kgjBVG/xchgIO383K+VkdQYOPnDa44jubNSGwb
 DyXKLuAfndNqyT9NI+/kd38jeCT0M1x0JXJ2JvzOXbVf1l33zrOtCETpoJ46ODUrEHmTcZq8K
 gE+8aNa7NUqIfAj96PrkpfOLRxdFpjcBsOxChnq+3FCmPhCvdkywwC147l01UZ5YCilZFE9Pc
 VqiWz0J4LpkY2BPD5pHZI9cxWi6hddrAHRhhFISWNXDxGEfPcKBjyHvke4pQVLuu1LXecnXIh
 WNiWuVDXQNaFPOGwO4KXxJNstk7aIhjCgZpPMLsdGiWJK9LOcwQOnMRwgkN23xp+jTgmEgSE8
 qtYcNno0WXRBt5ZKA20Ysq2ylrp/TYw0GZk1EtPSzbj5uLB8WF3hgrcQctflWUoU6iabuDyk+
 qBzUCYZGpXHuDDQSr05QJij7ArIQzshcamQEsOrxp8sY60n0YaDA/yx4zqr6PdYgmjet2u3x+
 Ho/q5bGtg2SuqgBceWeiB6g45V45eDHfRu7IEv7ihRvh2yeNaNgSIY7SarSUQyHoeTPF2senQ
 bq8spzTnNR7Rbob5mgKRm4n0ekQa6AbgJdcn4DzcN30F1VHKfWCwkg7f6rO5rwjQ2d7ENBfww
 MgF0+800s/ANk5MIzhg6JkqqqniTMhRrnBrI/OwEF9I+DTyJP2nnnVygjjaW+DQbY53NO9DJT
 akyXPqaRTbEuqu3wtOx4IsgWR+5RP0vKgq8SVRO/VkmCjGjEC33oFxWPm2ORH+kYUazw8U7E4
 WNH8sSzQygzpX+icU8NDCiVJ2mGL9vodZ3afYU+wYgTVd7nbik1HcsMJytGPyKXZaVLZreaux
 X070uaf7xzpNpvvsB4vJbCbMITDtScX8A7ahSHI1rL1W2H6eQfwROvXhGr10q2TsT1LS/h0FK
 rla/qXTDrwwSFMXRi6tCXPNoN7CZilncQ1n1Bo0PB79nbBATGfVDL9JebhhV7VTj58sWBE/Ii
 MUPVdgJyTAxefBWfGA8x6BIGfqZumsAtpFiYAS6+YJT3vaoNg2zStpx0zQ8/XLNn9C2hfn9JL
 dubTdX2WcTY5wdCjjY7VnAdp1JFLUgYDgZ54r+mFjOoCwJk8bUwrayk3EXcHrG1Kyr9P38qb5
 qfREsHE8dv0KGvB5Nr7tuO0GEYmHOwmD4X1g9aHnEKOwMqz/0PdB9pPYkF7x9OIlLfEw49hta
 DniNdmQWll0MJ23ETEJJ3qZuCU+256OrFfuLQ6Dem8CF4MPLhhJ8QETUK/Zh89SMZmYi0Youw
 BUaYspYf72aJmEhjA+Goo5yeOML5pKYLYVULAXsxUkdVhcU7eNRv88wDBm0D60Wsu1wIvUgKE
 1u1Vq7CNOxL8tfyCJTHqY0i8htztnSauwaZPZiL0IfeDwTFYemM9XLoit4Qt0c1NKKKGh5IYD
 gfW0UtIS5I7XhfXSYV+xjQ5OP8a86kRd6lI0ph2m5SAfEtSDxZu2MSUmAHTyqXQoBPJMQAMvl
 CzgkV2pVpBno5stxKt7d4XOq60ARUvvb+80DKTIhkbr+rJPnOYDlcJGZUabhjNLjNsppOInXE
 JngBFnSC8bojgU32Ax8mcEOTeYv3Fu8KwMZl/OI8ndhKuQDRrPljulvLb5gsj4OLhW1gJRpFH
 GrhJr5xXye1CHv5FsRhr12QvrxC1+wZ8pjnS30IJ76DGLhj5FheDMADCqOAECY5wyqC5eUufe
 vp3LwOKGDIfEgPhSRI/rmaBdeneHRBGvqbkxkPzkiteT8r310eL/76PO22En/QPjhGVAQTJfm
 GJLd63wa+07aphOy50le7wRu1ctjj2Pl4mOkDOF3Ifmk1i6TggErlPD2TE6KXdvSHgMgHL72F
 SgeCrVxSMOU670Oi7PrNCdaeU3tMcY4q91r3ttdHb9tGnIc9d6l1/NqICIkCIQT3f/TEy4q6f
 wbN4d/sIArxrb+x2h5Q2UmRjpPCoy8/yKyoRNPERbvP5SmeHhjbhG9juf9nePcLFJC0DqO2BP
 ra1rAeejcPLE+jALm4XXQNWNQkkq80T2QnbNUXtyCBAg55DkQASEszsoBYBm3Sc6NETdk3JPy
 TY7nPS2Qqg9lTXD4VkZeSNZw98pieL/UPSnS3lDjkFlU7WMjuTvcxrnUq7NaqmBiM46OD2DRG
 c00zlALG2OlVGNRlJ+0RBZ/KTX1rgtZzGR2oV5d1GOp1w8eyIKs5vUvG5xZTbOPCFjq/9MBMI
 Ii68iizTxNUK9SDLKlCY6US5QzEUqKRQ5I9S/cvOHw4+NH5AU38Q+KWDRqTJ0isQ4kJTObDcA
 c/8dqQvajFtwIZ/2a8uFowlyQdadab7CdlsZe+SHrPkx0PautOhY2VIXFVny7Tb3j+LAgMVIA
 zh1uTU1xQ36lTMd3irS6Rbhc51EuhjtU6MuNoImPOmXF6xj0jL+cekYyma9mVzpSdNW4DYAIQ
 ZgVqYWl1NjdureBbwgCMVfzl5hbaax8OP1zVO2/2M9SR/UfqKgXd+vjGldw4eN5wHcuPxH4gi
 lW+IaJs79SP1wHmSOAqbcuCQZl4XKWzu7CrVPf2dz0nvHolMH3HFlUAVoNgEvoS42Z1kRfFno
 FyCqPjV2RdA65ijsHI8+k72cYst+4cAJHHenVuXyK0s79tOORczYV0hB9Il56kpdXTGvZB0R8
 p+d8Rs95f5kE0Y8UWFCuo50tmbeRvyGHsI6o3G5WVE0TRV5TMuqUNsnzgTlZG5ahIeVtvPcpM
 HDdHShBR8615Ek/K94ncCEjF1HAm4JTjqENxdup3fJSPfDwi4fcxcuoOtDRz60cuM8QUs5VoB
 Cl7Mt8wibAglpKsjwbqcS6AGJ/IEpjU9ZpDHxF11sRJjzV0hkniAQdoDE81Af9SACPC1UGeVr
 Q/FSrsYxWKfldCVrgGVKEKckuV+c7G5vV0YEBlRnlUte3vk1cW+NL/pCIDnpa69kh06izAMiv
 vErrWBPdd/fzO0IIYhl5/rqhAERgahL4g82OmEyjeoaFSdeyWyqzNSmZ5vAiluZXgkh7K67ay
 SMk0Kc+6Bxwm5sZ7C5WnQLLABgzeHq/34QZm2QkPgK8xJvziqC03fThS1GEcqlR41V4WXUpk3
 Dq7YSAmCxiSTqAq2GWHeYHXhP1SOVBYZUQ5t1Y44H46bt2sxHSBVeryI68XB/guVjALZjN/gb
 IAY0/70aRJBnRhT153nE9hpIsuyOtcXynV6kmUnRuw5zlwB70qhRVsdeTj9QslzQyFyGJ2Jou
 emxlK14JDsCOoRcMVe15TE5Eu6YNf8KTvlIG+npvIr5OXSGizCTQuL/2T2x0VlLCI2H8FZr/Z
 ldG7CxL8MMgfM+c3tCPnEDbDRbtqi1XEsLI5mFYThiuriBiZOKn8ismKOllkFt7v1+kfMso5Q
 g4saBooxdUMLhkT4ads6K4ZDxHs9n3f1Y3qpoE2bO2C7Kwg7AOCldSRwU4Bbc8usA9GiUyiDV
 1ALUTf92xTaXDOXxj6ECCd7cWRuWQhOMjONSuZnUC2khC8G5LIV+dhRvzPvPOMd3wpGMrxHf8
 UjtGbnaRLDyG/XPYttYnZD8cj0yp9SKZrK+Tf5ePrKE9nFLvsVgI/OrGNKQWStTbtOBmXLX//
 qtttbzOcd9s48D3+mGpsnoxloh8d1fQ92aXZ37tDrmsyFpo2fKGgmvhFoFK7LVUdq6N+ZD8pN
 tiUAscCHGwxWitcM0lFDz3q6ZVNc0y+iMm9274d1JMX4vtIZ3hBjBBlyX3Z6B6GxqBFmXwouK
 YK8lKdhDbF+XzWP+ck3HzZY8/p7ZcgJfBUh/R5/C8GzX8t2fp9Cqr/qjvGuj1xnoYqGGD5JHA
 UumyIxFP4qARy6eNWh2u4jqPO6eq8uzrZZPWDc/Oh0Yjek4IM88rCuiYvv8/BEmX+NF1shhLJ
 QJYa9opqcEWzqs9zWqmf5FZ2gRCPOM+83AtASDID1fLl7MTkkbtpvr4xUac0aYm3HwdcQbipF
 Vc72hFj/7bZSOc6YTWdvRiDI/zXCJHbAzGi0LR91kZm1wQJxn9D6k9GoCFudx5MNqLgqfhjQ/
 Fqr/Rkyn1IxPsMCI8Xq/NhE5VqOFIaA78uyhpiV0EVJv5qKrZcfaoggKpGizxMEzvucPMoNSG
 Kk1jD2v3VC5wTnzjWmlENl3Qa1gCFMdaaZle2bCqOegcv3VGvDOYbJfy7lO/VWNXAUavx5Ghi
 U6Reue9FK+gBCZ1fVmNINCgVb6ou0jrySDdoQJooYwHfOZLNR2Sr71iD0tKNKuqygzdfMiOCo
 HDQasPIHgiQ+3ALfq96czskinmq4uDqBpjOqAo51flbKpBWKMmTzxASMBzJWtMQTd9DEGiwQO
 Pj4Dy0A2sviN8RX1Rp5aw7rnh5P+3MHXpzLajBcIe1UdzanlZqOEnT0fPkdFn1GvUeSIWojHM
 WS8Ypuf9HJWMiiCJ+6JBBPBUKq/YObJ1XN3I9Iz63UyR9cPzCiwbJFlL4/KWGO5GFlcBsmUaa
 rTmZHyx+B/eMDW5E0f9Xcdxp5jafncNuOQTE6JfWJVf8n+ZgCqVVWJoUXMR4c1WvR8AujKdtM
 gvOGZCioQGuQ9yHEXL5FAxBRtTnIYuZebkxoZkAxZrPpVknoH3BZNhkUTaZjUJbmE9fM9MRWs
 CTk2hZrx98yZjUPuPHRe9DSgsZQ7EP8DZ4aaWAO0Nfcj7YNTjgREqT8LAztflvh0UBUh5Ve9j
 wjyYoYIAskgZ/RqVNXKrnM27lMz/NuTwzyJwCLU338PtO59eMDEnl6ZuUrl4Q51YbXf0rox9t
 y19/f/gzz9/HPyTRuamrstemfh25Cf36mxrdaEuJDYvC+n25fxoOt0N0s047WKAgXR9WWzFk2
 XR0i650KXzEzgDVlXNY/GPzqM8tSa3aeS76HQTEYl10IbLx3EOxj3HGjKcPmNHyRkb8q/XNSm
 iTL4T1KyQmzaR+6Cv28ntg1RnMtPtskMLnJ68ng1wSS9HpN+7PamKFHy0/JA5ybTA+tQ5GpRE
 pfAGFiXSqUjf6yCpff8FP+XjLcfqxE4ys277WZC1LVkAw1vXVpu6nPSM2fZuTTZlCiyyPpCQD
 aQROmNvVg7TtvOrAKDrb7w614s/5p8TR83LLHISWACP7Qij1mxXoLEXGkGo4rdZ3DZq1zJxm4
 rwPMHAz1Bn08/vkTiNuBRadpxEUJbZDRb3l0IQoySoWxaY6xSFRjj1T3tCEXCmDdtFV3MMQyT
 DmQ0NlJwL1lMfxDcHfM+ZlNwfpCHz61scYQytGDW9Qylo++8GC86P0cNyz/AcQmiRkp3BJdQl
 ou9ckLfJpVo6jMI/5xf0QM81s0hYbZRN8hpuEuhNaVDoLWBuoTcboaKr7goe1Ks3dUOLioICM
 pq9f3WLEFig/6PE7Cn03RRfERI27QYtlYI6lhgXfm34V2S2gfLfjzbrFSShhlyjg/QejIaQyZ
 LTXPUD7YqS7f7LTAiTNgk/VEyI7I9jw1iBQ0FeIe4ajie/rZ9bqQOqcJrpKWVNhFhkhhvk7DB
 zHM5ZArm52sPMPSW9Sy34gzYHwc9oN58SxxFHCtavXLQkikjTzqFFh7eypV37doQ==



=E5=9C=A8 2026/12/23 18:59, torstein =E5=86=99=E9=81=93:
[...]
>> Unlike other subsystems, we have not yet enabled email based review=20
>> reply.
>=20
> I was aware of Sashiko review existed, unsure what triggered it, and=20
> unaware that it
> was something i need to manual check outside of the mailing list.

It's really a per-list configurable behavior.

Some list like MM enabled the reply, some including btrfs does not.

In the long run, I believe David will also enable the email based reply,=
=20
but that would be after the holiday season.
