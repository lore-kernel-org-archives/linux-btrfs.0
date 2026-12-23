Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989448;
	b=MRSZjOxRbv6BrajWVj93XWvlNe15HceITYkylhjihpT3XoWb9O5AQbZtCNts8+bpGYaF
	 nOVk807dOiZhWgy9aN3Kq47EE3smsqa5u1TowdD+9JtvE+E4o1ncvaZGTM6xED/6r9F8m
	 cEOvtf4sCTOBcUG2ZFih5CZANaDJrC6QGzTw4XrJWS+Y8K4ihC5jdP/crZHMzVwURxSiV
	 jLPjiNwJUjgi8xR8YrAFg4Tv308tlQAqnaym+HKRwitfDYP0b2H909EhO8V2YaSnQqqQE
	 o+qK/r+DCUi98hbbtaRijGiYfhHXx0LsaJYVRj2+unnkhdjp1ncCDz1d5GeP0OrnpxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989448;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=fZs7zBu1VbfCBfvUEk/f9yRbKh4fU+BRj92Wc4QA8FE=;
	b=XEmjQnaMc7DJhVArWH5yb6JzL6+JWusSdeZ411+/v20Qy2/h6Vj9zldLgZaGyC9jny/B
	 p9TzfWr+NnuEN6dx0pvzfYbmp4DuhonLEDUK0Tu4m1UYPG7D/7T3kGHehlWNvSoqgjZeJ
	 1qUyGu8JU0+8PouTGfrAdjLCyidYjweQ2AC++lK+lds0UsWCDB+eje/Krf2JlxXRpj2Nw
	 dXmZuq9CTrIUbMQC8e2Nn7ETDITlQh9F6jMJKJLV0TJLeGx0LNOjpjQ8WVylAT8goSPN2
	 ZTpqY6y3aBZh9S77LUpO5CWegX7aYRqIhEWSCKhzjrPA4AeJmkIUIPiRRQcR2S6Kmiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=TDXb1JXg;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F8E606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 01:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=TDXb1JXg
DKIM2-Signature:  i=1; m=1; t=1797989445;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:hSREQjhm5BxteTp84fXc5MAf/6cd
   dAlN0WArwSzWCP7NouEkYI9lDTCjWAKunIteU8lR7ZCpL3QRDdc7aKuneIcxGJ7/D1mWYTaOqBB
   BU2FJXe+rDPq35CqNMRx3b5+aEOsqLFYipHCXXbp0yGHeIESwW29/gXYwji/SvmYHS4LVM/ehmS
   rIPMHZbK52WNXM3a6IPgDVsjgkPzeM6RyfyHoEVTbHHDm1QIx7L8bk4VGDgCGLMgJuDPBR+xGMX
   BDTA/6qgr9OTnHaggjkXBPr3M2IB7ZUuJZMFwj5wBJKsgHuCnG1H4h6puQFMICaFtNYAXUZzaZ2
   srmAAp5HpiakbA==;
Message-Instance:  m=1;
 h=sha256:
   cfFYZA4PP2eBpeRKMxhuRjJbJzpKi8k5wWz3mEH+54o=:
   fZs7zBu1VbfCBfvUEk/f9yRbKh4fU+BRj92Wc4QA8FE=,
  sha512:
   y6G3ELjAHpk/Li3D2kIEKFbvP5etzea16v/PWbg1no8pv4/Bu6JaQLyxm7jPRk67+KlalHG87loTEO8yY5wopg==:
   uWsIaMZgP3o7YHlQ9ZA7xw/0MRoUfB0+Z7bvqhgfe1YqXiBZ3u5KjzFZBWq9/tiXU6q6/KihqfkKRt6zQvgExg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797989445; x=1798594245; i=quwenruo.btrfs@gmx.com;
	bh=fZs7zBu1VbfCBfvUEk/f9yRbKh4fU+BRj92Wc4QA8FE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=TDXb1JXgqy2tUG/NAFQnP6FNa3iYGm1NB3/QzF18GG4cEQqts5nzebnPR9nTv82R
	 Z5VWOsfNKcP3zVge3uWpD4B4iHcbcy89stSR4QnqgAQRAHBYC5qonHAiwKs8HjXI1
	 GQbOeNBj1pCJbYGXlegd1XWo3ue5JUbitKnMwR6N2uH0SqGjvYTJRTQZ0QSTb7AhP
	 JYn93z65bpAlwwryNWjM8xaJSm9gy9UBYpRG6FhnqzKvAtHWk41vqUK18esJvvZSW
	 t1mpvU1T6rhCfteIEditDPzSd1hIy5sq94LrYJ9lzaB6NkydSIY6wCOVq1ZmBRfY3
	 BuIyrButx59C3enhRw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MVvL5-1xppp31PGf-00URtz; Wed, 23
 Dec 2026 02:30:44 +0100
Message-ID: <1d82bd5d-0556-4600-bd24-7cc1cc60f771@gmx.com>
Date: Wed, 23 Dec 2026 12:00:42 +1030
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
Subject: Re: [PATCH] btrfs: raid56: rebuild reads from a missing device in one
 go
To: Christoph Berliner <caberliner@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
References: <df0e0f84-ae11-41a5-92c5-a913b3bf2afb@gmx.com>
 <20261222214403.1589755-1-caberliner@gmail.com>
 <5c52b734-d075-489d-b9e3-705c47e6662e@gmx.com>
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
In-Reply-To: <5c52b734-d075-489d-b9e3-705c47e6662e@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Q4NxJk1JX9TKdlQDzGq+3Dx65GQ100Js0sm5yrUtW6G6sxvOdWv
 t4jKjAT0cByMaqeXkyAeWFD+uN1FC8WL3PwfZ8d82G5le7/WKnYF2oCLOV/uJqvN7fG11hS
 JiB+fwTrh+XZvk4YCKnq628E4NtXAl0S2QGYQ8BZ4G2vZ+x6JG0hNKJghQVbFsNgJJnuqWX
 3HuX1Nrppe5QU6vzQKYvw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:DoPjY/HfoqQ=;mVvWbdVOCfA7BpW9LHrYHnhnb2m
 dSGZBbAGghQxlzREQqi4lFhhMs6jUSs7rbZMnBZ2vYDcUJvK8CUF1h7aXRnjvzal0CeyhhCEb
 8gMap97JYLn/rVp93gocPYFpIY7y/lvd9aERZOadJ7Zd68pcCnqmKUfRrLZ+3MJG5+G3MYEuz
 VK/do/HT4sWGdBVcdU0vhWIoa5yXTh1AVdzsyfpufx4KnsUgaKgnPsJiwxU+3pKi+kksHc+Xf
 A7o617pDAMavNeJD52BA0msFj/m5plIJ9ZmHT646mErMgSXP27T1Zdy+lzhmWOvpBx2Px9Lse
 PQU2FrgmKYnIjEBh2AsPei3NM0a79vFc54EVmcWZEIuo+Tu+i0c7HRV9SV96L/rpoAggDWqCR
 6zXYIYB5sEW2e6+BKHsJX19s+TXycw3bZJY+QP5jTmZCs+fF7Zjbg3R3esk8Y/Nv21A7iPSbB
 KLC683lv36NTTzGEq33mOCh7YabFjcqXSvnNxyu20mgqKE9W4unClWzaP9U4xLpJZiNTkX+bt
 tKqAwBUndxlriz4nff1LvYsSVuCvJLuLlUrIZs3fVN8fcSGTDxgUmDuKt17XU4LItzR4+SV6P
 ATFUy39PPqQw6aHF/1BDxK8o5udGhLQX7y5Vmz6mHY8kUFYFlP5/odemQKtbKkWlVXqFp0BHZ
 ceA+BoADUK2rtuNT6Q5Qcbqgx0360DinCAFS08DEqALZA7B3mihBifC+ElNl9runLBaISZGc8
 M3ikLRTFFd+1vnx8OArVX20rc2sCVaMjm+p82WyHglD3aeT1aqkb8subYlEa37+OWXt4L74La
 xQdpbY4YZK/+V3HQvNW1+IZW5RSxx2Tb51ssnawUNXOs9x/3C/eRjncvTXughE7vKL5F2RrKa
 lo34uEYdD7G72+fWxB5X69pfSWVb29tpoqI5v+FgctIqF6GQlr7npW4ymS38HT+2+DBMbnBSn
 pBPYuXkrqBrA3K0BYtqGUXMdWq9ZvXCu/98EFDq2O776l+P9BhK2/0IzTXTZKKOqLDl45HF03
 ydVClvjOutMMkHRvJdEiBSKyW/BE9ChMx96DO6qgQdqM0SsPyC8Er6upjqtn5itfW9ERJ2ll0
 /RA/4QILFvnJ3MOzUJg18jYoJEWhyEV9moAeg4a9S7kI9u5njwPrV5lBupG5l+aCBGwm7PC7X
 lH6ONfkmzkPJdtVKfw3tRoNYkAoEblvXJcTrknya5HYuYVhCrATRjb/AiYCJ+ubSndP4kfFqi
 U7HOHRoFkQjjzyTuOyfkI3xV9+iLOTxmiLQD6GF3O3xedseUWDjCbbizy8RYVzrsOKz6tq+V4
 taFCAU2uRcmP3WT4rKw4+jn7CtD20rxbZYa83QXaggAGv2R7C894SvBc5miMgw6RBt7+ZmHoo
 lrsxNHVx1jL4VPw6fM3y98bwb2KGLIT3AybSVgDJwHmho3IavTSaWrxAcOvixcDwEAs8U4LjF
 kd3ZBmiA975pxGF2naYwjrg/eF03rzfCiwrsaKHtU3r/OmS2NKZL1acjiEgKXjJIxSA8LNvbX
 cz/+yolI8ha/ww/foYLruOTxWmQKOY/+mIW7tI+iMhwrQ8A8mg8KJyHgTjKgt0WCP2sHGnJS7
 T30vXYZ9gQCCX2dENbpwqctyMdU3De2oen+wHbygQz7MnlNwZO+b2sI3EKz9lEI20hWbBNQb0
 Tqp8tv3FaHauK7DuWUQtUL3WwpD1dauJrkQStqEz+1Pl94D122WP95MiGMEt5c6Idfv9vaD2e
 T+7qNscl3SpkF2n0oz6sNWKQ7RICTO/He9qeyvuMC4Dh8j9sfUf7oyOorBPnm+vD6qbA7dUr9
 0zUO/zcqxVe6amkdr7xhPuc4QHr2r9tkyoDxPbq8UYkZ9Da8kAYhmHJ3HxZQZQc/RFYYoYct/
 Ec1R2Wd7yBCLvURBw8TOZcuur5yCKXB0F4alSBJX7Yix/rmA67H3vSPtvsx9/jnXwq48KERrX
 k46Iq8gnyKfKk0kB5C5VhxBA/IX8ja0B+tbmreof856DBwGZ3/MEBB55m8vtjwl09ynhVAjM5
 i1DcSxSLjIXsTh4BYBHMXWNKwTjLmMqUYdDyMppRrVWPT1GcwlJmpCr8ngpEq9SgxOJ3cLUyE
 68Pag/ST14Z8fYZubgfSPyAouKz8gpoIbn06wbPQXeDu7xPHIvXBpZT+SanSrPAOd3dDksqMk
 UkyALbsjqcD5NuA1AzhSxHc1qDgYr620K0HTEpNXk2jMrj2hflXeeFzHVa8ZXqBpQ7GNRa1SZ
 Lkn2P8kIdlPbYLg62Bjey1MJCcjCypAkh+DduiDy+FlTskG8xs0isisGI86d60EBYfPSTexT2
 nODcwkKlsKQFlIbek3ulYEAeVMiZsjWQXt128F0CLWBAOuZ8GUW/R40T5S/xIyW4KkjH5y+u7
 fv2Hx3MFmTEaMioMp1nUVigKm4GkLQVVlwSMnr3/dvYgy8//ZpPYssh/n0evlSdDi93qAxwqq
 +FHYQ4uxfsl7Fu8LLIQ5t1LOtFM/WF9Z/u6pkFFQoJxaVIgCFao6s0ff9RFytZOAF+NLCLYej
 HZdRiWTMsUoQd3hL5N3DIRg2OKOUs+tLP2C7NWgMPLhlUGbV5jjUDXqiMXMS46akgQ3pFij3o
 j86xJQl6rycg/8dC2A/SBcvsVPqvc1Nk3RmoPATgDwTcdHwTvb7zWUr30OAnfBZ45Hv72FMZ9
 C9Z1Ur3d0puv1FJIqHLRhyrBM447sOi+OuawcnPQaYIrpZtOdxS4UVgbatBxHcPEF4y8kMHDu
 lSY2IdkttK2KNxRDzhAa00tU8pT5mZ49l3lnbVeLBpCDMhe6c41Y8R8T3fqOhbDElq9+sKxhC
 1VlrE9sERYWYY9PuLPITUzgupU5Wq3Iir+sLcj7ejf/1eKqlFRLgYTSSWOOWspzzT8ojoo9HG
 V8e0Etrkd/vkTEaGBjC1Uy9OHkiFjNS4haF2Q8ZP6jsa/AX75zLlPg6XU6Chpx1ZZGVPfnFTQ
 HfpR72BN+I1VVe1aKjEurDNN101yHOQxK16t0nxhTGf1HxYBJtE8Ups12KJ45REU4xPixfbYi
 d3b7QEyQ0xYVrAUqxDd7CRa6Acz2kkE91wu1r5XFtldPRXWdq2zeQbZEa24lgh8V5YmZFIFcK
 zl9KtMMbUjiU14gjOfGy7Axlw4KH6QWdQtTMEQepe9a+JCAOvLp+d2D8ZjozxjZBp1ZQqQW1E
 hD8zJn45lImHX9QjymS69lGKHFASlA4BtHkqOsfWaDyddUAJ4eUsBLPIe+ElobDAmTqj7kVqg
 fCnkzR+FFcML9HuXPx4ktq7wgHWpgjiOe4hD7o36AcZAZPZ1dYO7DQ/sA/yyOsHZtJEdyQn+i
 pYTZc4xBKwtx/alNp4ZIPRw4j9sWKvA3gpsDzZARYrRfd2wcFAqxILINSlLLl8Geb/NWiHpm7
 vLQ8GLwTh3Q71UwaSbC0BVW9wwdYyP68LB1DKBz0q4yJOfHQM67pLf8Lel5IQbRIJylrRXEjG
 M1i9KI+9XO+bIspujP6pOwjij38YD0tFLFiQAonlHWWq5NrpQI8xkfpScZJSvgEYzSk+cJy54
 pLsn9jv2FTzFlP+Y3NQKgvM5BkzEJKUO5Bd6lTEEd/VvCuQ+GQLlAaJyIcXMIBi2kqvlEntg9
 QrqfVbpMplDrr6A70paqttcbc9Um8tGl6KCkLKSmuUWiruIuhcjzudCExulN4s+QH0dC1Kx0Y
 /Osof9NR/W5vmJPFgwlS5F5uw0p8fitOuynv2JiBJNX0c9ZyU0ObWuOVZN7bXN3frE0giy6/W
 DmkBP53MLK+QSmcJUIkVDaMiKcjztJrlSMFnJ1YzY4g4bRdpAiLHGfjTHettcug3/7bNYOYLJ
 rb3Xk3nf6E73AJ2sKN7sYyDErovS/cGk4KxcOv+PcmcuVWAg9r7y1yooF4s5Wb7T5G40KUSM4
 L7h3hTugLptMVqHlgk4grzZPnMYe2FvgQFeTX6aAAESuMIfn1F6TEAnYBFzY0/iGhgpJ0+gBM
 Z2ATpAbNI0mneCIeQrrJZMnTHBgy3sFBsXj88Ch0rGokPLNN1HDRes1aTqqOjmsEk8maXlpvl
 FTqnso5h400uBRxeg7Jh7DYo+A+pq+MzPM/GjeX06xtD7qz6jTUTioFBJ6cEpMx7SVFQoSOXi
 tDbAFvvVy/IvQOf19454nLEwEIJrqS5USTXtV6pAacbojX7tdpojKYW5/hTqy/UKhP0PxvDOV
 fSP13IixD5lGV29sihq2MzUJCG+mBL21jub91hn6/D82fgDO/7awWmCawYaFbBUFMJgLW4GDO
 f2N9COxi9PQtGQUQ0nglrGfHNB5q03AvPTt9lH9ooz4f0D+CL+1GoCAu/zRUQAaQkstsyKmcK
 VvXBrWr6PK9MpfT77e+0Lr1UsjoycN/6VLpHIcEB3e9EHjo/njk2krF0lEEdLgqnV7d+vATmK
 hB3FPWO1TvLHscnoSGP5z3qIozBm+1uUJ2NapPkaA145C5zzeqFRHIfugd2Go5XkW3Cg4NnjN
 E2vfmO5PXtRDo+bYLWj9pLuHBtuuMazQ3n8D+mu7tcRIx9jySD+DmhxBYAaWePDggJ8g6N8hY
 iUgVqiEEQrWIDms4ztWwHSfLmloe70YCGX3CuRVo2lHATXN0UF77+NukaOqNJ9tDmcDUon73v
 gnwg20aMnMDSmtkbIayGUT7d3hK1zyPJMPH6qEC7Ax2MbjTDr5FAQZ5vtYn0zxpakobzSLyiB
 KqXPrZzPlFwi2qHMOotHU9LqaReEeVQS7eJTYMlgyucS3WfPcBqMMWlvdQ72n46c+jpgnUXE2
 AzL8T6i5RwEkFropxzMqD9psFV/D3Q8Lh1CRIhXdHA97/XeOiHVqr7dwF/r2jxAw3/ALlyGoE
 2JXdN53ARDhSbTXC6SjBG5nGaYiFNMfi/4moPtLPSyC+sCH1QMiTysvJulmO4fOu5eNwgiRTm
 0eftSzbwLQepUF3Pm9ZF+7DoE9SPyWKWJDpZ3+E7dTSKQJ0SNB4L2BcQuqUS+iq5CXTo2FPRu
 nJQ6Js0NK9zGS6Qo1M439odD9pPAwBwcqHDgd8i4+dg1D5l9wcZ2fLgNjlaArOflWx/BbmDbV
 siScv3Pz2uyOTAw5I7fctTzp5GUDhX11H3/M2iAq7W41vK3sa3IF3vMyF/h0+/4GFhchW29B5
 YDSsCIhsop1fdsFE0RLjRLFZ3OHNCrmNAQPxH1+0mTZv5X733igIMKG3yDKZstFaiNS/vrCPO
 Iw+c10CCOxtwoEawIMtep/9/FesL4FXFUtaDqXwGt+b/Ujf2crzNPAGQLk7qQW75+D38dJvBx
 fKI/kX7YstmW1xJBbi4pqZ+0qGUKVjqRPAKvukK3781hD2eH+hpphBz3ytt/ji5rlQIUE3xb6
 j92UclV3a5TaRReNnLFMrtgnCL3U4R1mqbZxyXjjOvxwrBBUxdJfeWCx9daIw3oWSuwGBC/hw
 JLUKsz3Ru9EFLrep/6dkpK17SeJQjTL2cgouQJKCZq9hcQOEFCm1lSpweSOWELxU2qMWRxyJk
 ozOG0YACTd5u3P86sCf1OuXigHK+mOZmroBslBifGU4aRAOAKNELeIDKEbc+n3+f6Iz+dcIE2
 YtngACqi1c2LxYdaQ/Ezp94BzHd4w6oqWcQnI2GhNsIufECpLFsYHYFC9nZw3suojSXTQvYin
 omLlaCWUDJzzYjG1X03VX3hNcvcXYRH08LjhKApWxJep/bJCyo0Z/5ZCPRZ/2bXB2jehpc9W0
 +NoQTFe7lkQ3hxTk38hHJy9KpqFDZLC3ihGUcLMmNISiijokOedbONIELqDzo1y8guAr+2xFC
 Ztwybze4DKHR/tHQJRDmSNCzdCW5aaT9P4HemxUCMpXHk0/E4378CX96yuSezPiAAdTVqHw4O
 9C7lm7e3t1nNkJjz7bclHSGQ0f3ARyA1LuA/Atek3ApEr53P5cUmFTklOy3I2GoHODywX79Zs
 DHDFdxsz04pd9k96UXIY+IqCx5n5g+H+zfx5VW/w1PLLloeOwKtLz/YdJsJTbOphGpuObKVg6
 uNXcCAICC6bsHOrPkpsi0m+0a+AJycLmwsIXNGbDxvz9Eb2D3MzbQufCfkJqnWDB14FcsoMek
 9KGaV5H5eg7e4dMZtekMc+2gthD79AAuFrrFD/EujQx+oP8zxz98o7mhEVCQJnpbIOLw2Lxv8
 SmdtBZb/RoS7s7gqPwr+JRb+HSsbTVcNc0QFngvx2QE2Bc9FvF2lUiw5G38xLPlRSuW/kT8T3
 oa8ikVmpClOxtbJwEnkhtrdhV2dnsTpHmZqTg6vkWvaRBUFjC2u9z0HdSYahqh1Zn1/Qut2Zh
 AausRo4kLHxCQnrVP+9xz0tvF23GBJNf37+9GE4akF+jiPJ1F6PSr84k2cZgTx+Hy+Fl4LGGc
 fFKtHl30aUD4BuqMa9TePWqCE9O4OT4amsxuSCLwNhwsYAz1Fwbd+F39mKj6uoTz7s90D9yCG
 pjhi2/wXBQN2Wu19oUrsi1w95jcERvXU0pfPyfLbmRAciLKg5eV7hP59KGvTWQvcDG/mc86xZ
 iu9ulpHS+PwzVG1jio+U/GlinobELKEmnQ7N0DXlnfcDa42hzr8VKQxe74efDovIPXc814oqY
 MFGqlqDDmzu85zeF/KN5caxWFczTQpujSttC8jTPHtlIFfUGt+QkgGd2x8kqrrKiblVd8c1O/
 K5wSnMFMZCRSWDqxySeBn7E2/f5AXwNuEnetPUmARhvUlfJE0RQaKXTXK5uBGTTkIcLJx89SU
 JaJ/jU7fx5SKwTWZLmsQiVUoY0vl2bc/PCbJ+fjATx4dnge5lrprQwOZ0JJ7yCQexSA9O5DXa
 UYzjjHeEFi17OBtBAEcSSFxifDocfZ9q7p0rrbuDckRnJslOQ/qcXR4gIs0SB/xUg4/+tURCT
 kAQhztriSXd1dk5erU6E3q+BPNkOlTpi7p9tf2N6eMyQ3f+dmSsBOqoFcWk4bsGZ9quI+ji0U
 +oVJluo3uZycaNvkOrGurLxuOKOqL78Z6KXaqZJ+1h7v6nde+CWXNXVUhofoZxVeI3XiABZN0
 gfn2sfYpBgY7KjwaZ+x5SKn4u//IOIhWJBctpxquolvBaTyFsceZAFPFI4sjERCjWkqSXrqG8
 NwbDBRH/yn5r9eIVsKbZSulFYI4WkgLDz2fjztOFU4p5gSaGuBzdQUAIxx+wHGJ/VotKKL15o
 LIjn13amny4G6P/IFrh6Xzu61V+2+FoT2w+imkORq+



=E5=9C=A8 2026/12/23 08:21, Qu Wenruo =E5=86=99=E9=81=93:
>=20
>=20
> =E5=9C=A8 2026/12/23 08:14, Christoph Berliner =E5=86=99=E9=81=93:
>> Hi Qu,
>>
>> you are right, the failed read itself costs nothing. The extra reads
>> come from the repair after it.
>>
>> btrfs_check_read_bio() calls repair_one_sector() for each 4K block, and
>> each of these repair bios ends up in recover_rbio(), which reads the
>> whole full stripe again.
>=20
> Then the real optimization should be either batching the repair, or try=
=20
> to find out a way to reuse the raid56 cache.

It turns out either solution wouldn't be anything easy.

The read repair is always designed around single block repair, cache=20
reusing for a missing device may not be a good idea either, especially=20
the recovery path is not doing checksum validation, unlike the RWM path.

So the better solution would be improve RAID56 recovery to only submit=20
the minimal amount of reads instead.

That looks simple enough on a quick look, I can take a look after the=20
holiday season. But if you want to follow up the series, feel free to=20
explore this idea.
