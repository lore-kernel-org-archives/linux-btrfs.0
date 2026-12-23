Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016875;
	b=O2XLCttLjNmXSXd+RIZQawwxHTc8Ca0iBUGKpDnv5PQ85PrDB6jcY8ZD5oUS0x+iTUan
	 PEVWmnJdtl9MU8KcB3NUbioh4IQKuIm2qvh9QNbI0vgUBOsNSMaysFfa5UDvA70FhzZ7i
	 XDBgDZ3daKwAY8eVKevEYnm8EyQ/vDQ1UUxLMJ3x/wLcVkwALk8xfS2zi8JZHSDS80qYN
	 8S+eDg3OVyGG6zQJu4RU5c+tyv5xnyjt//liPRHgOOoJx09jl7S0od0MP0w3X7EmpGyTd
	 OWOESo54O+wpvue1vAtiXHQ5QE3ApireUdUwPREO20GnseYw58bWpxt+Nj5OYmo5isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016875;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=klw5fIMmmwELRHsVZajvNJSPzOHXgNPaW39hqIB70vM=;
	b=p0lB/ubyj6xNnExph2PDBxQ47iamzwrxZGsBLnL3CzfFapwWasIRdx9CNlZ3B30DKzJm
	 Yjxs7FX+R8YmPKvlPlFWYAgGWJgl5sQtF1WcLzTM60F++1wlKOw8t29KQqa8RZAUU7d49
	 8tCzcWtJF8BUwdtsub+dd8BuBY0nIPhmTux3SXB/tN4Xfo7z9PJDYeBBrkdids5Z8S+Zd
	 O2xxWyJK9eNNuFPet5E4zWSoEOlPdpt9YPxvHu3za7RmwJF9C8ai9MZBVjAWIG9WGgB3m
	 OV/CrmxQpfWS2JHJx2ldyP40JlEAuR6qE76lqt4WV/1lh6wLDSoQgK5tULu2nMDn+1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=l1xdbBCs;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1053E606A33D
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 09:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1053E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=l1xdbBCs
DKIM2-Signature:  i=1; m=1; t=1798016872;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:jukJp4ItNpqXmQA4NUQU3U0R8b0Y
   rGcdxg6bhdbWsUclsm29IXAc/wIxBgptzxFrXGiXrPwAU/Ml4ifSKW7uvHqnZOy38kh765yhE0k
   7VR+dbWVkgJmmXIAj8//XTHgJDdm0WIdoGyAERY+8Sod/XcORX3nvqQY9pqeQiu0YKQDSKjhF13
   VJHS3tbmxV0jq4w57Knjm5Lyh5eNjrb9m/6OuSHRBeqoHJN20Dw2pzXaTZCtMzYWeDd71F7rlUs
   vPbW2GU32rseP8Rdd1Kc7WP6DP+/9FjRS5ZHuichg48V0k4lG1osKqknYPvTeILQAy54XMcPlRQ
   1dxA9/qMo3Igvw==;
Message-Instance:  m=1;
 h=sha256:
   XGbXXKdeT5u1Gc19Z2P7trAqK7EH+N7dmgl4Ewxqb0k=:
   klw5fIMmmwELRHsVZajvNJSPzOHXgNPaW39hqIB70vM=,
  sha512:
   BNWP+YQVpqE0lmdpnzOsRb99t09D1fqp+49GZR+zneyakb+ZaQxtLCrBHgfikbDh3KP5WXEwW39SCVosIHIVXw==:
   gmxq03el1QT7uw9Zy4Mgakl4j/QfsCYaUP/OZKMUQQ/Pa3BmW1slFhcMWWY7I1xI2XY9gUmObTb9r8M5Ef5vkw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798016872; x=1798621672; i=quwenruo.btrfs@gmx.com;
	bh=klw5fIMmmwELRHsVZajvNJSPzOHXgNPaW39hqIB70vM=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=l1xdbBCsxBVxGeqvPirPJgmNB20WtIwuJ9MHGEuTrKVvS+r1gisqeTI9b6F0YZ38
	 6TY144Sn84Zc+sVCRtAmOEXxRyDADgU2Rg6cC8jN5krR0zV/fv6pJ3/MwCpbe/PDn
	 g+sdda5N06SnxnFIqPYoKanBl8hra3Yh5l85JRHdtWa5A8yICVYuJWs9hiY2GrWEM
	 5BlgpYG+giRI5sDvM03aKY2AZMp0mFQLv/BKVNSoNVpEHeIU5lflGdpjrH9TJ8Cr2
	 HKOvjLKld64hnXNCbnWOHVWDlF/L65iVDfxwvTaNHzPLLALjfQBtji9nFt984TU7e
	 4clev0AjNQvjY5XcCg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MNKm0-1xzcOj1mVW-00MQJX; Wed, 23
 Dec 2026 10:07:51 +0100
Message-ID: <07d811e5-4898-4b3e-8377-428de850b60c@gmx.com>
Date: Wed, 23 Dec 2026 19:37:44 +1030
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
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
To: Li Kaixuan <kaixuan.li@ntu.edu.sg>, Qu Wenruo <wqu@suse.com>,
 Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Hanxiang Xu <xuhx@hust.edu.cn>,
 "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
 <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
 <SEL0PF8A7A22702BC9FD57580A06D245F9EBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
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
In-Reply-To: <SEL0PF8A7A22702BC9FD57580A06D245F9EBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Har5hV2CTyr9NEjUswEHHaLHUgwL/F1XDI49mqe3h0hk2PDwAtZ
 T8MvNRDvRAMpTTWQNgEncXaGHQsBzcj0kaFV7yFU32ClIridEKi70RVJVT91JfDww0wfbOp
 6qRpnsnPqdC+EBtI3EOZzoESYy3h26+bhYUbJtZLa9QDvRTdNm4/uWQhxYyp0bYsMR11D+9
 cJ1+MxTTZK0NP6Ihg/XBQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:pbStGNoLI8Q=;NauK3Oufg8eASoSP/s7er8+McDY
 PvkGGXa6R4QYcKUA+RYtFBBC9bls7q76LH5S+mrfmjloF0FnwYPPnO/VVOQCo2WJ4iBJ7NFdq
 XD2lxwFv6798iXoSBielTC9sd3Zt/NpKfSfK3GHX8Qh2JOb3a57DbTIAlI1lCk8+eQlwoSZ3F
 YRy9arjnEgNfEzasTRc7El8Sa9JnfZNzeUFzTyJ2RasdxjyxPqtp0c82d+ZKMvDqApTNgMEWL
 vBgccSkyJ+VE4b4MRcIrsqn++O9ywV+ZmZknoygJ19lLaPWLnXAH/msqlUJOMbh6OfI/tAV7k
 LCSXQX9D92t6v6FY9UzMJndRkleMPCXIKmXuRNSodLG2Fd0PWxG3Wp0GwR2ro/dLYtcdCOPY7
 QnwXiyvtikScXQmMxjiiNNzBOtV4VuoMoMv9q3tE0I0JN+OK2vWxJmV0nBfETHwO3W3ErdOKd
 k+UcJ2cVP3zAFuXv18a7r/gES9E63BdDSodUIMX0bdQVJ/Rm/zEbBOCI37I7LhnBLsSDWLd38
 0tei0VdCVJAs+kp0jRFIH8ICBhxfgYp3FuCsDCzu6a2aPCx5VZ750Wekrr+JazEt4es2tTu2B
 HHa70KoLjMYDNwI0R9u5WP/+YQDcoLKeGAOYg343Ljqofy+odvNOJu0kAbHuGuMrBAnFsOUdF
 ndUjnK1tr/xTd5CAjZH/LKj4+ScLvjhZl15mpHVQaJ1JajuMDeeA4useh7VcArICCUvh8pztg
 98hpz14Igq6UHau9ENxVen3iIlsRCxePIbgD90CE43gm0OMUgjD5Gb14GZRYdlZrILxvctPq6
 pXgT3RwePogOF8vn1dnfeF1ZfQqAO9gIrLfmj32pbjSkh8SvUY0P8OOSkTUxcDE3BZ7USNFLm
 hR8HgTA1x3V/HlFU4b/H8B47auSZZDDq4KjeFsmtTZenSKoiwf4S7IuVJtW7PXwBtb9n6FRbd
 kQsg9cyb224aUk5YWuKtZrgFXMbOx4moRv8ElIZ5ReEbEoTnpD13G5TaQScCj/LbHPawpAPKS
 NgXdClYM4TnkJXF8ADBJD0+4dsHG2mP+FWHlIdxyF1XXni4hehdxA+4tUDcPrVGumkIMHDHD8
 Xet7VryQUK0hqMWwKAsV5eiCd5SJRXFepXykco8DpodG6ztBFwRacyOuHLNTnO4ECYK958rfA
 VPYQ9ZKkTNrOT786B6T8E5z51iLEBiSSJmv66/Ng5R0FkcilUOYqLVwB6g+uPKP703+8IiIwG
 FsINhHscQ9r4M0f6vRmbEyImaGZC/yn+DG6Jolgcr7ES4C683lASG/xDz3o2nZXejjpBWx3GM
 0eIYjz7W+HL9fyriH2sAyaaMebkkdXOwsXyCnXz6kmXjHIdRySgCFUnCAiVsM8xlkD6QbAig/
 84He4GQfLSUcAw36rd+IbyBKn9ii0nFYiSVl1xUuoYkrz+zX9naxgfVwrejaMaVWv/x805nwR
 fb2vibUaVJ29NcnopjlEflg1KIwwt/w0Yh9NPIVfCoTbuKM5ZZS0whWBeNuQuqd6mOvcEInuK
 WTORSz0K/vhJSBddU0xLyJ79W+6Nv/RBm1c+knTrIPKyxQyErVRbEobb4TQC9gmKhQSEUI/sb
 2CQRy0jtQl6VczHAWqWw1Q4Ab7OY8R9zrpGJnSPIJv6g56efwys2MrknEexI/jRYxY56xjbiC
 zpiKWtEalFI9ca5tTUQVi6V84cEG4i+5Vaiz34ZmrgoGM6KOUBFC362o+iuyU3BrE8PusLTWg
 LOYsjCzOjMb3C/PznB8aWBCU5lrpLRKuhMcf1EyqxpYnASqOVaV/ucgAyjR5N3d1baZWAoaLh
 gU+cbqQtMcEd9W5s5afd7hlXq0YcYO5266Tr28vMuX3VofWtAeTe/eUS8+DmPhtu2EiZDOcT2
 9/VnZHjZgAJIVlml+OVDKOLALlDZ2mzgpb3husQmKXpy5GulJ9ztcMaqyg0KHXsmBgkqWLZGa
 rYzVeaH3LzSEskjZulAOdJGJmWoMJ8v5VXgJkm/5U79bifLYjGgs5hAoIJWNKcfTOsWwHsvNT
 yGrAqBoFgLFsfNumeMES4NN3Hb9V2Y/Y4qqXV7GGarWpmbQtVUbcqjKIY0jD5Nvh+WY0JxxAs
 YdBjgwXEKZ4uFE+AgLL3j4rEkdpjh8Jd9HZVzFVpJC/aGtmY2nurDWfQP1UY7nuIlDsv2QR9w
 Kbb1Y9aghH61NC0VI6+JAW4PW9fOfJdDuxMeXxiVi6o1IP0a6VrvsFNbwJ4oD2ct+xpYr5CGM
 csZO203+JSErts+/k1z5ZeA55tK+EvZ2Wn28+S3guPAfvTEE1X5quOrucDeXdtUCwN+PdhFd/
 8/DDMSGWJy4f+qAloF2n6F/UAHaCYYgj+TUUGk42fBQ6TOVovuSJfw/EWZJuARQxLSvHbfboa
 86Hgye7YwFKhShAECUq8lyZ1uyNKzzY6CfvV5B0wQL+89XszkMn2vC+ytYfO5plLuZJNaOETS
 ZR6pCOaRt3G2mDOC5QPKB5/i6uyp7Pa6eTBvYmgXWpMLvPbtl+B70stt3pPrykqoBTIbysmXP
 QEAwctV2ODnXAmL1WdL6qc4mj2JI8T/Z1UF7PH1kK6zuPlms10pXSAYkDucvQ0PX24Z1JFDoV
 vzBdqkTnNRNTgpxRz9GdlXBqONSO5pNmiuPsanAXhRt7FJftFBfjToVPGyK+rPbg4gxgxlZAI
 xZyBNSE62Xsf3ePaTMCIxgXWkRbTb+scPjEeu1jeui/tseM1jdR50VxWwkfp8eRsD832D/Gct
 AJNQ3t3YK69UiAQOSCAhyAjDa7tBG4Da/P64CJh9ETe9ZZ+2rd9zUzpLSKQ25NmTF44syKXpo
 CQZDmcAJvRQO3lV/pqGajlCkqj30CoySIvCgDWW1iZ+LsSqLRMuf+Xf3/3w0AEqd+YJoOWUeA
 leP2ggbxFlB01r0mJuvfuTbKwPBRazRD2UzOpYyjJFNnN9dSSw/J4oe9iK2hqA5L0mGd8q7ex
 oftgauQG5e83R4P7CgE5WZqranMj4Wo1KgG0wONh8GorjRt014ayxcrgHVF6lx0BHJnP0Eq6N
 zV2IyR5ZHZWx12j20oOUy8t8KISBpbCg5XRcwwV2b1WcPHv9+nlDRMrTb+RtZBCsihMGl9FEb
 sJLxfVotXrF1tCw0xTYryGsx+I6CaMd1vaDPLtA6kZwIWwSHTa6/0SCSuHRDtLiFom0cswMjH
 T9KEl5ECMmigC0wsyXo6JolWbdZY25EGJCNvaI1mZsx1VPVNfvZeGn7zKEc4zF8VLP61c6P5R
 Yum9bS+dBQPOI5VL82YnR46qYIbkLJxOSdneoCRH43+uAA9uPdHTf8l32kKHVs8ls/5ZmUQDM
 uqjYuoXQvLv6X3bjHh0NpZy8OeD6JLVXpJ58Bp6k802BuE7jUWarLtykQHWLi3acGzYUdxywD
 DH6HjqqKkp3OJ+fgED015SdVVp2C6Qop7sKVGDTkHR2O/lyV584TcfTa3O6zfBnJdCWz3eECY
 ZAkNSqqDSWANbRpp3pZUiN8xCWyBmaWxw8OdidikveZESGagU+kSP/niDZDL+bgskws90Iyyh
 +AsVeeLsWJqk1cidMmzsp6QhA9O5Ekx/SEfCIkvz+sYxk8UMF4y2hGurVPpvgKH58zb2rL+OE
 Mf043Xl2GZh/KrN488gIg1cae5ZaNWYWWq0BNYSJT8pyGLvntzwaA0nLPRAoISF5gT+lOb87+
 BvwvDPgMvJeKbFkhse6KrOfv6cV3UckaS82doR+h5nndGPlmEsigeBpYgOoaKGu5v7aiFC5xb
 xAcZP9viKtXkVItTlXst5Mo81F4wvK1SkJR9WWbG29uq4uI3J1t2f6ynyaNy1kzRlv20cdmAC
 Y8Zz3nOgTmDgQyxrpLWy/XxcEcaWHeuCC2EBN6H4ZhPqsZ4MM9BvGNwGcZxkS0YNvg4LY/u6x
 hxyVlWJHQfcJbDrKeK8khrpKWga/lpfactlLhgDwCEdCZh/daThO4g0nttqVvF9C2jUmx6QNW
 oyJYE+SlkxbWt5h1j3EpeuWh1baN9iUMZ8g3izb5nH8/0NDOMQlE0AZhxFKu6bzZGS0wvKZbD
 e/eJYXJbd7FA8xTlgwLlEze5XKinIvgynmp5cJSKZ30ZSLxEMRNxqOgIMSh6/r93KByDA9fK+
 c1UOJ/3u4pLvBIDmTa32lvmlUX74YHW84UTBmYVdUufYhKZOaJQZbithk1bQlatxwHwrxn+/X
 Ba2yX5MWsY7iY1n972jpnJRspFy0c4eiPEA+eEUc0ymuRUWDfLaE6/DoUotww8zK9q2PjubTX
 KemnGbHzCOrEOC3CDWCsilPDFQB4X/GDi0+ol0QDq8qVfruei3ai6A+cRvnjKTbZqqWVFsSs3
 U6epRVZfr0E+LiUUeM1F+9NXcoM4UHcbOjP6LQpS4KL/JanV3w1JYtGf7SsVjKiHuoHc+kJ5A
 eDaV+H8hoIs46yhHYtL+7HMh4xJ+JRcx0w+nEwIt8ZiW2I/XjpRcZ4P4H9dMJyBj+UT8FMRIb
 HHi7JHS10hVFKntebCw31DLqYN8sX6wzyBjPQG36PiNoLYl2zZyNwsi/ecOQAq4qtRu0T99g1
 s8kZvO2z6gcX7L3kEfLn2IzL4ikGsxs1FgzUSMn48bU4aGMFYdN7EdGWmHQsnE90ngVOtxAAP
 vI2TnAgWTlcwBA4oVgQONUmvii3j/HKjmo3oc+HfoFI80TzRp3C6VkNBjmRbi7LN75DU48evE
 cgPlXXR3ciiZChgS0lu2VwM/Ht/mIaD3ah9r81NaDGZDSBHLHNDd7fN88HgR0XDIYNWrXe65j
 ItARNDm0Ovsgu6m3b/arbY2OzDWYAaawRqpmV74mDz/ssg0E9sX7eZ8jIGVgEcJb5G41JaVCw
 nyS8JWgN8g66bNegeQdOL7Jvlym6hMSOkUHhXu/1hwl5qvfytDMQNeXCUtHrCaFCUxiqea+Ci
 awpnjJfmg7Pv6+1Q352mLYLP/BnWjcvAP/GJreSHSPkrAgENsuyMqoSZSFo3ewAZW2tsxkWQR
 mcjhRPgquj8QZM7HJriSAJfEtn/+P1Um3wpArYe3VLdJaErjsYcSAGwugya4hv8q5Cg2C+nnX
 exDQ9g/EuNePLtbj/HsifBYwB7VqnyBCrpflOWnWL8AalRBa9huKcG9AdqXm4nCsaEAkUJzNm
 sFpZ/+227GimKzs3O+J2ru68EOXP6B+fs7gMkCbXYMIlN5KNGdJmdrTLZTp9CjA4xgpyqXJgu
 NN+ROCaiT9IWcfQ4SoUV2OGtJlMsbjR3jaDFt733h5Jq4HDYTtjLQnpBPBy1e1DdrfRgkfeTI
 BElbDrT/wvxwKmDwYUd4v/yW47rijOJBQSrp20VFRaQmNvJwOzn/PAHtJHUoHRzEQiyGTDxie
 DpafWyLo3jfJhVrEu8F5EpiBTX7I71dXmRkutTL/oZwgvnvvNXpeAJQhlyhSjilBXTbewm4vb
 FLX8VBeisX2sRtsI7pXHb4qgcY8Sn1Ms1Ug5ZdV59YYw8lPnOfqi1RZDoXqg0eGf0I8uoMmfB
 XIeD11PeIms6AsBHXrGuy79usaeYs6hcVFRKEZ/Udt7J871dhK5Rbkfa1t0aW81T7xqfVlFs5
 o8RHSEO4r0z0tlxR84l9TRZM0wV2Awt8YXvyBNIhKIyyB7gRCABfYccPgEK5f+wTJiaYCpxlb
 6ZcH5SwQgZbrkwkMt6c3HxW1r7/CLk2hODDQQr+xXrL3MjF8pDSEduyRg8RxXPzL47yGOYvdX
 2CAQllM35GfV3kLyGLIh6a5ceVVHg28P8wrWXHi06zYZVG4//BocX81rI7OEBUaNMHwGO5V3l
 TMC5Wtsi2jYD34Sabylp+IZC8ZNaUzU91elhDcTtPash4JfVROYEF921vsmY2qg31bSHSkdsL
 EVm2/Wcw3VYQiuUL1sCYS7bVAmpHgGpaHM5Y+ERcguJ2I1bQFojK2sAdBvAUPJ1HNCVVs1PqG
 HFRlhcF81/BiDpO+z3K2Khd8NgpnR9N1PBccR7wfgKEvZP360277EdYyxfQHCoDCQfvhrZpzt
 d3JgYUfMfWQcRSwv4gWixpRmS9zpQP2kVFjujT5pZsI3nrLS6pbpY1ztv79hxfqwuUoUjkqBF
 4pJ0qorPEdaI5HjmR/e2pbWDrcsT33MCSXZsPvgJnWKS7azwOSEHx94WIrvCxWFgjb17sZlbc
 bMna9i/ifpVjZrHCSWibk/AvvjxxQXpDtbxzHnEg4jlghJX1/7+LyjX4zRqeZ+CCGSDVX4iy6
 iw/T1KVbYJ/pOUvyrDhp1oiCFE8akgXQmDWOpm1YFkMdheVhX0pi/Oj7HktzIJ6IzNr1h21Gj
 YWuUHL/CTR9XxMQch1Y7MwJdK22xTnnI70/G5oYDt/TGpDYPBo6WyQWUdPEsXN+tmKPojqJeZ
 zg/DSSnFxKOdD3KLVsVPcwjo5REyJjz7CrU6X+SCiSsFpx9eFvEKRh7Ot1M4wvZDD69pooeGA
 94GbUatYwzEz4SDDaFkaD0cXGBsNxB7QthMFGIC8A4LTyjviJtczxlmcE1F9HwJ2XmHCw9zao
 /CNqUP2omJ88zE2A+XR+xgdNk2D5aVTxPl/7Gq4A5wHSFmGFNofm9P6EVGkX74rRYgqV2M4Gp
 robJ9M0t3QMi8tqXxYZqidrte2gOxy5NrLBBwt/Ns1UMaTNK1sEf76kRpE8EN8g28hjEImOje
 Yxlft9RgtwGRR/Rf0ginAUsvcDYl47DQZ3gTA6X8aLCjLs4um+RAlXV5sMk80bnl2SSPktnF9
 h0SrLfbE2dygsI9dYBHl8ynbt1C8JZ2ooxv/C9AY3fvZBrA5SGIaA9OhdcZVoAWy19eCVUGf4
 1e09r6/+qcVGTInptvO1d+KRk2dXwWAnWIzCPtfYawSxnt3w8yc7719xJncwAhfp+SeYIB01v
 74xgOZpunmNbRjrCOAeALpu7YJ4Zhaz8FVSNyx2Sx/dQqrLgwhhsmDuuecb8RqpqWJPAPzIZU
 5/3+hSPc4tMxRVlc1qU/nGCM0vU+G/n1s2m6GYP31UWQCU8jbPwSmVF98siDXyXRDBtoGtpKT
 lm9O9tXMH2N49uU69TJhEEr2cGoaQnJPM+9wBrZhYT+FBunbH809fCuqO0x5kMebI9h8a8aVY
 t25dhkOPTouSsZtTsZ5oqJ1HJge5PQADxW5irVCllCA7LdG9lxLMUmBzSKjQlPgDyAO4wGnR7
 uHyTXdVCwYsz0KLufoUSZ8hOUjh6c4x6spQ+ozzo8xTTZrwm1RXNIGolTJpV7cVw==



=E5=9C=A8 2026/12/23 18:14, Li Kaixuan =E5=86=99=E9=81=93:
> Qu,
>=20
> As the co-author you questioned, I have a few things to say.
>=20
> Jiayi and I developed this patch together, and I confirm my
> sign-off. If you have any questions about my contribution,
> ask me directly.

You're already in the TO: list. My reply is directly to you and your=20
co-author in the first place.

I just want a clarification, and that's all from my review on v2.

>=20
> You called Jiayi's assumption "stupid" and told him to have
> his agent check the git history. You also questioned our
> contributions partly because we are not well known in the
> community.

Yes, I called a lot of things "stupid", especially for the tags usage.
If you feel offended, then I'm sorry.

But I won't change that as long as I see some weird behaviors.

>=20
> This is disrespectful and completely out of line.

If you just want to escalate, go ahead, I really don't care whatever you=
=20
feel.

As long as this reduce future weird behavior, I will definitely do it=20
again and again.

>=20
> Jiayi spent considerable time reproducing the issue, analyzing
> the root cause, developing and testing the patch, and addressing
> your review comments. He openly disclosed his use of AI tools
> and provided detailed test results.

Upstream does not require LLM disclosure anymore, and I have no problem=20
with LLM.
A lot of well known developers are already using it, and I am also using=
=20
it daily for development.

I have problems with *HUMAN* who have no common sense.

That's why I'm asking why there are co-authors for a simple fix, because=
=20
it's not common at all.

But since you have explicitly acknowledge your contribution, I won't=20
bother it.

>=20
> What exactly has he done to deserve such treatment?

Tag usage is part of the patch and contribution, and should be corrected.

> So what exactly was the "stupid assumption" here?

Again the tags usage. No one is using reported as suggested-by for=20
addressing the review nor using the original report as a suggested-by.

There is only one case where suggested-by and reported-by are the same,=20
and that commit has a history where the reporter is doing real analysis.

Neither applies to this case. The original reporter has not even replied=
=20
anything since the report, the typical fire-and-forget behavior.

And my comment is just common review reply, no one counted that as a=20
suggested-by.

>=20
> Every well-known kernel developer was once an unknown contributor.
> Nobody should have to earn a reputation before being treated
> with basic respect.

I will never have any respect to anyone who just sends out random=20
patches to random subsystems, other than spending time checking what's=20
going on in each subsystem and building a basic sense to follow existing=
=20
practice.

Nor respect someone who just wants to use this to escalate and force=20
anyone to lower the bar.

There are less known users and other contributors focusing on the btrfs=20
subsystem. They know way better than you and your co-author how to=20
contribute, and I do not consider this fair to them.

>=20
> I have always encouraged junior researchers to contribute to
> open source. What concerns me most is that after this experience,
> Jiayi may think twice before submitting his next patch.

I think not only him/her, but every new contributor should think twice=20
in the LLM era, to consider if one is really contributing to the=20
community, or just find a way to earn an upstream signed-off-by by any=20
means.

>=20
> If the community wants more people to contribute, this is
> exactly the kind of behavior that drives them away.
>=20
> The growing number of low-quality AI-generated patches is no
> excuse for your remarks.

It's also not an execute to contribute to it.
