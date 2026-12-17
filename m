Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541920;
	b=cH9eySoUhNn9ygz4LxEY1N29OUdJiW+tHRpF5ZVM0dNfFsYOlHcOlQqK+QVgSf+o4jHc
	 HP9AG6VEyQRQZTfv3BxIoEic/n8QBXhJUvbZfgU122oTSd+bTG/cPE2qRcFtjaFcTghUs
	 yKQifDysBXMPH01JkwKVx2CI4oeulQ3vO2Imzzpt++HEGGVzq/lcyI3WvLsdoCdWqVPhC
	 T78nksJmizh6xmMiZvFGU3VzZGm8wds5eMJYrnxIbs17/2P2ttVjnpyP+Vc+16jYKznbT
	 VXBh60m1JyEtmm98tLru1pmVQGErgB2m3nifxM75F4bMpPSb6+eQVy/gmPhiVDmIAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541920;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Au3QmOJnWAoe+U9q2tftQZQvkIadS0B9OlIvWmEx2zw=;
	b=xc/bHA76FZzqZQWqnkPzmsRmX4BjxMUROoLW245WFl598xum64oGB4lINxUBO7Q/D2CF
	 b0E1yKW3nsD8QwTrtY3YV5JEmJAapNjaEuZMrnAzBOjSEryAdWU7xu8ntq+CfTGTlCYy9
	 5Ow6hRgWw8OtkATep8TtHBhTaxwK2d82yuhpM+HQle/XCvfEeUjiyugf0UL3TiDB0DAcJ
	 XphJ1VgbKLaFTJPcCdcg6vvzb8JsE0OWeOs/wZEd/F6lhSK7VZm70Rrpl1A3WXpJd21oA
	 tPL/e42NxN4W0R8iW6ngPpv0xxhlNx/2G7Xvu/y1/hM+Ih154EoMXTGucf6R8V8gqtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dGpekhYc;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF90A606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 17 Dec 2026 21:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF90A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dGpekhYc
DKIM2-Signature:  i=1; m=1; t=1797541917;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:LJ1dwOvjqLvCWHjivpn+4mYqTdiY
   3iOPF/S2wqbrtIYPiTvtL+5scndE//e1KcW2uG2sgu7r5wdXvUyrOVdAGVYhRnOdc1aKhz8Mdk8
   VhmPgnRHD80Bi0MgmV9ubkTteKQrcz6WK5rXLU4ROUG4mWCS6UwAra99kMLmuDS91suTqdE4Mnm
   5WxR8I0x1yRML03oK+cHR5bZvmLVLJZcu68vINAvO/LnE+/wKFdZjp/78cIH17hiQjIGFf4feYE
   POQaHlXwPoj2zjxDc3NpN2D1sLrdc3ZNyjwYEuaJ+F0vkP4WtvnntPPSBaibKiPZtTh019s5ZZI
   JI5wh/LsqTaZrA==;
Message-Instance:  m=1;
 h=sha256:
   hL/fkHOhTivJ6Cn+krzhJcK+v1rkUTBSjnXRHBiTAhA=:
   ohjfFSCorgToF9EeI9iRgPB3N+pUcsBIFJcb/Dt2RII=,
  sha512:
   gSZtgPoizE+YJverV8YnQ4KoWck5qoiaL0tbSn8BiXAfz1tPFXxJTxSKu/oyYOaHXryTebE7Wq096Fd/CJuXpw==:
   /koKbLbXLD/K3T6etB0M3wQ4Mbz/lEN08YwpThZim4PZtOtlj41Eg3rjesjgGokQf3tZzyFf1hA/WQDVWKd8Pg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797541915; x=1798146715; i=quwenruo.btrfs@gmx.com;
	bh=Au3QmOJnWAoe+U9q2tftQZQvkIadS0B9OlIvWmEx2zw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=dGpekhYca87PtxkoiBiJEU7Yo2J1Bw7hic1lymjTlvZeT+izV/7kZAxeZLjldEBp
	 48VyBp6scfDJhQlpd7SQlZRI7AgqcZkDqTaWvOEjUHG+aar6FCcpjJ8xmshuoBRX/
	 F1sm6qdXEf4UgDjnMZAXze0uEsrtlaJwZmfRsZqHOrUb+3hHU19WFOkHGpyQqFZVN
	 MiUf+85e4XUpFAJPoNsQ2eamLP2oM5ggGvlR5UOzITixDZ/1jMDdDY30MbYULKZ1p
	 /VUC9ZwYAuajPL/1/9k//FRti/iyUyhvZKLn6/GM1eb4B+4iduKFfs+AsOkRHNwMt
	 P/WN+cjoRpvJW/6xww==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1Msq24-1yXNOE367M-013rnX; Thu, 17
 Dec 2026 22:11:55 +0100
Message-ID: <3fe1535f-c417-47fe-a24c-87bf68ef705c@gmx.com>
Date: Fri, 18 Dec 2026 07:41:50 +1030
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
Subject: Re: [PATCH v4] btrfs: don't let metadata overcommit use uncommitted
 freed dev extents
To: Umut Ulas Aydin <uaydin@amazon.de>, linux-btrfs@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Qu Wenruo <wqu@suse.com>
References: <20261217132256.3333620-1-uaydin@amazon.de>
 <20261217201111.4005072-1-uaydin@amazon.de>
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
In-Reply-To: <20261217201111.4005072-1-uaydin@amazon.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9kWl5n4RvHjd9ioEfAjEL5dNO23Dw5LdIDC0DZjLEXOOpU7P8Vm
 7ACIs/zG0m92+52VQESN6UXl+hmv9h3QbOFqJVH+VJqvA/R4hZ5DlXCeot4tH2PK1bLant5
 RPB5eArHkxMI+czDywZ3CDKK8KN/UpowyaYlzpgftHigs/0ChfmXyl2guZJi2/rceso7pEP
 v+8K/bLlug2dW23G+MTJQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:UwYojdl0/Ng=;SFW0u32E7t6ieb6JNJ64uXiajOm
 5KL7Kx48SVFi+cnhleB3RXKybrofOk2M1xqV0R9wcLAjDp2gOBVdCqdluM0qfzIvsXS1JqzPx
 UJCJ9Q8TdkyfC7f/UhgDg5F63DJV9tjses6BBGYrPYqOzbNij91C1U+P6baLY5mDUnXKl/825
 56d9N9LR5GAGv9ZBbOJ8B7u8eyd7DUprRUnnCouiYXVny4mYfdE9qdrdFMhz7LhYp/dW3ZUmf
 vh6FH8azFaB5iJlHOlMFT+aaHgT0pBJ28Wkz/yONguFfpin9kJdjogwTolKlRc97RsFAP/ErI
 dumvFpdHtMxgimrZSSm3K8I6VZgUuujhnqXMXS0XoJErGIjR5gMzKm7Imo4Tt0Qoj+RmzcACm
 WTQb2UkNuTvhvk6FPeDWQ40YRQ5IEYinqAJHKMx77Q2ATNUnC3cdS29htjmHbr71/hm6bTQ7A
 lRdG1QIW5TietbPMg0Aj/sjwwnM3Go1KkKKNiDzBmfOd2E570lxlyq8dKD7Zl8TjvlVbp8kWv
 zWmKkZH4znWULksxq5eleiwmk4vA+aG5d4UH3czYpnTC91lLFnQAWgENbn9/oNQJ+WXOjBist
 hBXPlXaSXLgl61NNpyu3eJlf02UF3MsYyj9ko2uSgvNpRQnHIMQU4jzvwCfqtCL2NRpMsaS12
 7JxC/6pO0FSnEqyHIGu1VHFXCNthfC9ajQkZSwy9Kw4LX301864t6z0J5O7J/U4btPJzUejH8
 bW4pz1IX74Wq12j5goLskVCOaWhEJAbpDvf4FbK2NpECgQHCdA1bqF44fYDxRez4CghJlIw+c
 HSTEOYShrf7QAFKlSOkn8fKcJud2xxIQoC4GMvp4i/p56Hr82PSiW/qRDyGBAvTML0VA0Fn1e
 disnma8K2lzn25c4JzVZqU8rvsSTisf/i2PLYAd05xkdVNCI8v8hewN7vBb8sPdg3mHiISIHf
 qF7+eBHRq4fLVvoWoG3/C7wnAb1q2usiuxKZrKQNZB8Vdy7yKVRur6xmKNYw/9goSuw8IoEJ2
 BbGvGu+cDN7qSgIDfsFc3L06j4R75kZJQ8ZuSYDB4Tuc7aWz8vfoMh7VKMZbQ5JYICZRsqCNr
 ZMIVY3Z9r2dSXCMSz/elotOzVTeZRyZsdTxx9FFFZD+bTj65P4iYaEWg7oB0ZOSbfKLIqlEbT
 ycD/yUpunJiRPzhBdu6/Y07Xg4PLNS/33Tly3G/5NGRwoJSKmu0DMe/YgDcjVFyfZqhkO8zNT
 PYPFZCC5Y9Q46AliflSTBA5Xe71qHVwQOyEZhILV+WlOrhK+4JW6ywy3bDv1OqVDTP/Xlq3c4
 SwmBkZ0OJUcU2JKLczaD0yRPxv+mHfHt5bndx0av78R9qIgmyiea/E3BeM+1hCQO+J4N5iVcQ
 IE1W40KTqhAmbOHNVHMD8lfM56U2BFdl7Yonj90JVKt9Brms9qREoW+dT+t7SALC64bpqxGkv
 grhn5m9w3dGOb/mcLQOnrCN2gwZ+FSNX9IULVdVdxKzewPrkg1nUNaitNcOUZLqJZvGcJwXli
 zB+LAgS+XfsmMI8dRacyQxHbEqpQtNtLZz6bQB6aK9IRx/l1xTPPI4eS7cQwqGoTmvxAMtUN1
 fY0STEzb6AUGVyxPHcOx/NP9HhGWqfOAijrB9Wpf9O4mYGTH8nu8eYt3SL/SZD/C/7SD/7/C5
 ZT9eCbddrVap/3SpxGjWHVydkjg70C5PSXPhuoxnL5aP//UxuUPC/uOr/eMp2pZiPQWMAemnk
 zAcw2J2PSZUH+M6SvOxlTxEmXBCfLE5G0yKPNnEfQqGfZI/2cvkrHQa6xdC7gJo2vcWB/xthQ
 2jOw+mcP1wmq6r1V2ybytYK9s3WsTtcCL5nPxY1NPXhkHhz9/IH5OFTXv94aQw4YKpyV4HgYu
 yaMzBjIEU6y5trrXvHLqfQyxoTHz5CiVzxqwqwNbXMuUmP5B0JdA8soIfvHS2espAZpbWWEZ4
 MtaHYhGl2YNh6z7gZvX5IA/XcprUy3aUN1VbpbLlhCvsrS8EJ7Vfio7tCbsF05V8/G+WmnJeh
 dASSPsHKUK0K7lCr29TOjO9FEN3tGSlBlWKBUFqsndK0viYwGFVa0IBUJp59fpUqA+0Izb6HM
 VrlZHgdV5sqbBDetZ7kdWtHyAXcftNQezQh7ukNGn9ECJX8yl1nxPzisa6gfginyCI4K0Hxun
 f3mnPIvIICgWhJ1SDiHptEk8PFokMLMulCI6s09EP0MqvUxqmn7EDO27Zbaov13X9dvW98Za3
 1UrmHejU+tFxfmZJzRF7sEh6U+d9FwlrFNONPdQudi5cXSzDhBPGFyUnaJgffN1XVom6HNk1f
 7ZeSfD9gH33MMYWL7TGcERWXPEkfE8a+TnjswrHOIaBKj3RdtgRJZ1Fy5EyU5R+m+I2YCU909
 0ElJN9RqBQru1WN3pacbK84Q+35aoavqp+DjEv0XFka72V3TgmFK0FkdmnFyWREJSq0yqd3gm
 MA+5v1pF64BNwWvPp4r8S2LfcMwU6kpH1APzX4NSjfu3mLI6emfLrixfe+Ydjjk8rq8v2/NCR
 sBSKpHkZnx3GqiZ+2/zvUSF7oQJio8tst2BEJLceykyUghycjWCQD3jqvt/s3RmUbxY157k7z
 +S9PI5UZk45lphmjggR3O01DS0QhdY4UYgPfGcOPe5sGHCsLeBTG5SaoafVBrQW98jxSkgJuS
 baKQjT0/5aZaGpz1ibaEGvEFUXzK9m8IJE3kfStsMuLHhxxzaWgxd2bVXbChY7n9svQjG80u5
 hdlL9rG7hs5KBzK029qPS1o5HDWcV4eYl78A1N2paFcLSXf13Kf8CrrqZHTsdUBuVX0y+YhPP
 hr5vyjBzF24R3Fyrp9CLlFrdxPEiKilHNr3bwCqQnNXGJApjk7b3sxuQ0A3mXhHjAMV3reevb
 JGC78rDajIsKDtIjp4vHT5Q5YuELmFlz+Blu6af6BS8MUWYqkwEEdu3QNzR0jiBlwoGeyDY6n
 OwIL8W9PDFh6qpKiFZ898IggGld0CBuzmul/cZzjWqMNP4qOeUo5eHXxWRKyNtcyqQDDL7NC0
 +dzZ07EdAmPU34aJ8hhi7SDr6xg77l7iCHGGG3oCcTPngmqS3NuVGmsABrQV0evRrg5a8elu0
 VysKG0n5as/wtt1u285gnJqebN4vUNDAibAlfecVgsuO/6ecgUlNP+kbjE+rQV7nwl5YGGlaP
 JW5pBFLPNcdCDZwSG66zSKQc993xwwC3+wsxoyzZkyfJ8qO0MJiZGULDNEyFwjkkJEXiU0Jj3
 gRyp4atOLfMhfogkZG4P7QZoTc0jEfW2igfqYb/F8cXFmlDof37S3Gnj9/QxinUVkRM5VxIjA
 PqvYXDd7g0r9PZAunyMNjYwqkynFSUCg6JJrQyZNPzmgFXaKJpvt0Q36qNU4KpWNK9kytyF/L
 NIEoJOTSdhy4VBg2akD9EY6FBC/4qECHCMpmVcIfwiOEYtjMeY4tGCR2R7/Erm4Exg0+MrKOf
 H4J9svS6QsfZk8gBXiob35LLM0hbENQuwBh5n/g3TdBzf1nU0+n+1AHsB2NNaXsZHS9LV4sSc
 y9GgyWiRlcRWk1zPGEWoJB2kcoXlQb0I24YVGByPMEssxKLrTmSWE0xcKLQnMbSz2e0e3Vppr
 euc8nPHymRGfnKf1Om45QdSHFL1xUn0YhBTalNKwlrichB9TwgQLZ/aFDY0iaVWqetsVR7Rhd
 kOz4rdg2OYoMvux/2hxGi/3UJHUpeJXV4nHo+dEJcY0mkjiHOZmbUhsk/qJmRz/q49ejFI3Rc
 eWJAchnk94pMGug9IQYW+1PLZsIG1b8VAn39jwUkHxFsmPonwSVdKvUxY1zJkEwJ4QE7lAJj8
 yGN9tm7aN3R9k5m6MhyXQpqXmiSLKQAit5I3FE2IfJZ0ddV4cv0qpdqC3M0GWSNGSd5HFNCtF
 nyApeevFjjcc93XmkRevd7eEJMMJQiKbZRpYIUebGk6A20ammlY5MBoq2f5PUa4esy/b7rDOW
 3tfnyf0WFrsp7OuruVXBsoerk6ZXxoj0FPpr9xM92Jg7bfOifq0+5vqDelYMG3ozQQjOhWv8L
 i+ZbRU0vVvvPLYMpDdac7lCKeUTkxwkxF0pZjAbpVb5ZGlkiehfzu4LhDlozoIKIq+tdeiQMA
 LWIcyRF5RqGqIk25Po5jDeScYfT4qt5GGg/f4lWXANHcsstpHt5vzUNANseRRvu3BzrFaInyq
 SiV8EOQ0Qn9tY7thmS+HRfXUGXHTfiGQobG8GvfcCdYMn7z1a+2/OfyIcE5yJcMVovzkua/lZ
 i+f4YaQV3vKHFORkFt8KQpN9FQ7FiLxIZinwWegsHhU/Jn+P48RDYcjG7NNk57mMS+d3qO8/F
 E+BPaM59DQXxds6wvdyBjoJGTW8HTPVZWrmQUMlGBHSB2lUvLAw8witnsjnThltoYbl065IZ/
 X1Oe+TUUGOACC8I5papIEyFNAnkqmuB66Ak1n20+WvDJGj9soXz+iHp9U1xF7HswH2D98JruA
 RdjDHf5pYJ24rcgg3h1qmAs8pls5S1/tqUM2OxU/Y5v+e6bIN4BSr+z69ueJKIyWmt0WuTYjO
 ipH4wQb0vmV3CIAGZ28lyk7ocsR5et1ywxlzbJVeXldYC6/EGGyHQ1A+GSB0wcpCelkcQJDsV
 xA/QeBrpvCJl1NkiuuJp8xi9JVyK25bnc8VtnsAdBf001jDNLBhLZgOjgX7QGRPfRrJe2lMug
 jbhKmY2MX4uvwBJVZXCErRfIcvVqDD+jE2OwWP7A/1OjXGSIOJSSF5VI8jhSueyJK3n3XWrdo
 mKfespgrU90mp/IreX9Z3QSVtrGqw8hpCzzRBRnq8OYiA04GDPRUHfcrjq9cYNH/Cvc3QjxZc
 T5g9FkpbZ29D1S7uCtRUc84rPAC7erl/C1llTrJ36qVk8SWb2f7rttZafrhlNNZq4DKJhdYAY
 /QTbSu1+5F+UabjmgQV0Cnp68FiWrfwwbR5VggSM5rZ6GhZu/QBbd/ysYOE4XkndFbtcYnAT/
 hI8WRlRACTrRaRsvRPSWt01d8uOCgEraAc8KsfhW5o+J5mbAtl8UHWBabMjGEFptG+whABmes
 MxEmMSzU2NMbhmNYMN6s7FwtG6mneglgJHAZw8tWxqM+NBkwe9DOUMZAW7OQsKDK6n6DXmslx
 Ygarov3/Ik/aIo3m0aixAVY6WA6xlEMtLjTQ2AeIjuHPdU/8M8tF8DXjVWaIbLRWTw16W0P08
 ZAO8Sbmgji1mVc/X7gmpkOnLwPzqcWXg7UtQ+mNAXiNdVW2hA2SzXkibkkarRh51+aJnyJnIq
 LJH1mDJ0SouYmrkyiAaUxSP+W43BG4DpxoTMBVWhPoEzJ5ibEV8bGQWDNzwS/myL9dwFwuEZF
 P5B6HhmZmAxIQv1mY8ESkTB+F7csmRv/PYyeXqc4S5vo+f+4zZaXXKDlqZPOhJFTtsgxx+82H
 AGvlhF6/7iQYWMHJGjIlPY4iya6jjENMHuCayI224kDjva5/2OOd1ayELoCUF2h5Ndkkep4ad
 dV/f+JrSmsXFHaBOoIUbCITao6TexzdCfh2J9KiCloYr7QumxluTvpBimjav0Z1wG81Vwgogm
 fiN/p6VYfjN0xpPYq54ahoAcC5v0Q6NvVmP1TUeeqMJ6aoiTHmW5LwhjC2H+C9y0DIDCsnlCi
 wN9IWVobu/4g6bWswAi9grkU7MaFiqPL8jwFWJkOpxbKD7CB1DKv17qX9JAoWCkBsbYyXW0f3
 MTU7AZvif7Y/pjzt41mBbD/M/ifpBZyzKonG14d/hHErOlqCeTBrXCrUDJcRn5ijt9lU3P9hK
 ayA7PI0HwLR0eOjWWYz+hIkRIM7aIKTWFNf+EECN7uiu+cGXQGwTrEqiAILGXCN9E2+0JDbND
 jTkiD4hBRrM01j97hqcpt/NiMt9eq3ni/T2jW8PM5onhow9UubayUwj/v5yxZpfLc3e8UVagc
 3fAF10DOQQ7MgSKgTpL4NVm6mcVsNA88SBDW+CgJvYp723eXeFB+2C/zSRZF+Tw5I71aWL3oI
 D7cUyL/mlUUqJtGh/K21fwDvlEE5jlHSHXbwWyEhe1l/6RN0byoeb0DnNBUpr4f7L5btpN5hk
 VzBGQHM6WaEH+5gFOukYosOkq/A7CmbhX3jr/axA30bfLJZNLcWJ3YGxir6rRGVd8fHQk261k
 JtqrBftOnwWKZIxT+bIfsR+YBJV5ACldTS9lcsM/qEYPrHerdbV1up+Lfa0m9ATby2wgqS8fx
 J0AeMr1RlQAkpgYegYqNJb4Q9LUSLue17fWMYlTqM7emyoIm8aOpPl/SENXJRWUndP0rXvIH1
 ddodsLXS/PPYPO2LdrStd28ou6arDdiH3HQ/MfmbB7goc28970QVk0KKxftTJcoLAdBJo69Ue
 +SprSVTcS0IEkuAKh8LiyDi94wWB1u4gCk9wLQaVgrrfOH2usTlboZVOGtcL/T97B/Yqp0UTC
 mcMC/1UTnP/lrA2OHwI79XMgs95Xhu3Pi2XnHWC26+gbA2XHitfC84gFZrA0agnTS25tnLzQr
 JpSpgVJdDyUP1dm/A2bQB+kfRgo++OAYKXExNbD7+ekvoPETgE5VOOXI1pkSiONygF6Y8mVZe
 yMQPb/q0TpNekGXcgfh7fRaji8i5wgXUppBfnppirTgfYxUQISAUoZk4a1RedWVsm1AfKNRrX
 S3EDuqH3SKzbeQEyZtwfidcmy187UyL8sM9tOYqwoA67c1hwO62nixbDw2W1Uq5DnTk61ajDz
 Ozms3VL42YFjkQy2gUjka12jhAwpN1CT6AUQmSmy6QNppERliX904ctW9O+TdcxJk6NlHZyb6
 QVlOGJsqeabO3kT31JS9wijMXcjjY0KrbtElxLcEW/bWuwoYT9Kg/qIElGTMEnyJiKaR+UUTH
 C92HHeOqapT5/dNjBdyCUdZ0Rp37/gxbYqT0CpmWct5Ym/C7xORL5OCkuiyldps7ZqczrVW2P
 IjgYdCP8Y4ql+jeOMbOkd78M1uOrTRmqcJSU+sa5WuEFmLvTU6bsdOFTuDwVL01tUX8te3Wfe
 ArgD+jwCM/jxvV0AnQ5Wli42Ex4gyECI9I8yM93Wr5OPTiMhNm3PItb5Bhiulhe4W0NSkHbmF
 wTq8Ff3UXibNATk7P5o9VphHiWPSSd5TbkCLpf+h3pkh/Yl7Uqb559jdcpr18hyGp0qU4y+rG
 LgEdTS7cjGbyrLUMQZig2cWn2kpxmhmEa6icadZjkwTkFkWzFBaupRnvG6DPM2gg==



=E5=9C=A8 2026/12/18 06:41, Umut Ulas Aydin =E5=86=99=E9=81=93:
> When a chunk is removed, btrfs_remove_dev_extents() deletes its device
> extent items and subtracts their length from device->bytes_used right
> away. The per-profile available space, which calc_available_free_space()
> uses to decide how much metadata can be overcommitted, is computed from
> device->bytes_used, so the space counts as unallocated at once.
>=20
> The chunk allocator can't use that space yet. find_free_dev_extent()
> searches the commit root of the device tree, where the deleted device
> extents stay until the transaction commits.
>=20
> So if the metadata space_info is close to full when chunks are removed,
> reservations are granted by overcommitting against space that no chunk
> allocation can get in this transaction. Their allocations use up the
> remaining free metadata space, the next metadata chunk allocation fails
> with -ENOSPC, and the delayed refs run by the commit of that transaction
> can't COW the extent tree, so the transaction is aborted.
>   fs/btrfs/block-group.c |   5 +-
>   fs/btrfs/dev-replace.c |   1 +
>   fs/btrfs/disk-io.c     |   7 ++
>   fs/btrfs/fs.h          |   2 +
>   fs/btrfs/relocation.c  |   1 +
>   fs/btrfs/transaction.c |   9 ++-
>   fs/btrfs/volumes.c     | 159 ++++++++++++++++++++++++++++++++++++++---
>   fs/btrfs/volumes.h     |  38 ++++++++++
>   8 files changed, 212 insertions(+), 10 deletions(-)

I understand this is a real bug, with real consequence, but the fixes=20
are getting out-of-control after v3.

V3 is still more or less acceptable sized, but now I must doubt if this=20
can be done in a different way that involves less code changes.

Thanks,
Qu
