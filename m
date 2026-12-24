Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148936;
	b=3vpPfkuVxi5ge413Uc6uSO2bS3WIcEz7EXi23rRnmXueY7v/GaeqrTI+ic71teY5IA3p
	 X5G1mJHsrLoORoL8uvmpBXGxbtvMhwhDxzKrjuphgz3dixyIX2dweuTLkQaTfYREcjQUj
	 nAMA6FablfVoPg6/YidGJL//ICQPViuc8SPPyDdjtI4mojZZNrOE+GIF0r/N8RIN63SeA
	 j8frOVQ5zucGq5inuKttdlw+9spsKJX8+SfRXltO3MBo68tkcGdZlxbDE8kfdSM71ftE6
	 H8bOFHGuoXqshr1RZaCPQc4bBkjWcOka6VlkGOCa19L1uWjtlzN1F6CJdhmkFq3tCug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148936;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=tFgh7pVN8pW1TXmU74wTEIjQXexFOut5ATRd/VxGbv8=;
	b=y1A0kfcehIbmEKUL9IWMMH2seqhA1C6P9R93fkHzBYbu/jK0zJ97SrigbBvmG7Ji4N1o
	 Wd0C046JA6zlG6rkFoi1hQKisuZsdYxDdtHnTbtoOp8MjMS2tC1ywk/Xkf02QbrDgP2Ot
	 mE319qBUZc8o9o0CkwjBv1ke9uU/hxz2qFSjQaSexMZXirJEGEQSRjYjXqEHHzPx8g43y
	 W4M6Ds2B1VNBdALSoCKQ5I3sdDxfbW8VJeM2B7gpMsS3C3P2gzwqkxw1D6mHCucAsAW14
	 41pUi39pdmstuk6e+TUxhY6Tn3u5mHYWrvN5wx/JNwLbwgh/1NYfvZjL6ypNMZD0IPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="j1b8iL/r";
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A9A606A683
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 21:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A9A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=j1b8iL/r
DKIM2-Signature:  i=1; m=1; t=1798148931;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:HAc87l81kgjSJ1NkHKIRetw0wGdr
   0dOVtLk8QfeWktaus7tcUADW5059fcUA292Lh6KpzUiy1YMCOIhlad03LChlzmIcHeC5nrz1bp8
   TubEWTga4Au6dnkVh2pPQDBgbf6tep8mOe+mtNABLRXER2TgUDozV/56fF3qZ/2yibWclLSStYE
   3U2PcnRiYyLaB1D14+mK80EjrfMGGg3P0oXDwpiqboER1birxqtlNQToyLMCNyejpLJs9LelGc9
   NsRwbM1rZS+JnWSlFLqFu7PaFz6GE8JNGJoWXb0/Roor8ccJBWSSYfe/33H2iP+puN+af0H1Yjf
   60knoo3RCySe8g==;
Message-Instance:  m=1;
 h=sha256:
   siIlNxPAVDIdukVWGlNTW+2jKekATASDVmWe6WwSJAk=:
   a6gwVD72bYOUIXSPxzqx1AgM0gamLXdqD/azocB89lk=,
  sha512:
   88Xf8fNT2lSGsu6RaTT9Xf1JpWFPrez/JVlDDnfagg5nHzpCgdd3pS+GU4+GQH+CwnwYK5HovEXgT6gpYYtXsw==:
   foIvUfULk94SqkQvoa/MannTFLlRUHmErmz3/1CCIDQeHw7pNl2akn0gbAM/Al9N3xiDBAB0CbY3nP+QRbjpIQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798148927; x=1798753727; i=quwenruo.btrfs@gmx.com;
	bh=tFgh7pVN8pW1TXmU74wTEIjQXexFOut5ATRd/VxGbv8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=j1b8iL/rkBwT6LWVAKA52F3WUf67IaGcyAtfGYxKk4yvWC8YB2ipbe4z773j35y+
	 64P+xoS9r5emIvTbYzxH3caHlXLbiv4vOIN02AtYBHp7CkgAvGMr+dN3lWaHUY3N2
	 qg6mb4fzXKfIdq04m2E2XSgW7TSFjaoe2B/0CDxdbCEJ/ZDVxzLv5+epWYBblsGb8
	 dcy4Jvl8/z5Xl2YM9oj87KFHNvwH275uZtWPDPPxme94nNyMvXvPL8SpC4HwH1PbK
	 h6+XncjIuLkABq83yhWsES2s7xq2TuRMknojVuD6GkgjiUuAK1Rf+79JOMMEeuzW9
	 TRGYTga8voxKxvu6Iw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MbRfl-1yDRTD3TD7-00acp1; Thu, 24
 Dec 2026 22:48:47 +0100
Message-ID: <40749ab3-4232-475c-9fe7-a97e2efc795e@gmx.com>
Date: Fri, 25 Dec 2026 08:18:44 +1030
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
Subject: Re: [PATCH] btrfs/162: mount the seeding devices read-only
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org
References: <20261224204517.1379368-1-zlang@kernel.org>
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
In-Reply-To: <20261224204517.1379368-1-zlang@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:J/JyPHvpMdRxo1U9eQbhz4o3s50iWl9vxOkqMHVxnXiuMIap7+S
 Zf9mUe/q0ybigMZRcPsIw2Xg5nPeyk38SIpUMucKUrYZ/f4J1XJ83eGyT5kCGpja43SpyfM
 tliBCZsNGFQPAFfDMsFs3FYV8302F2YDGpbyMIKhCywddH/LlrIqHEMha8nqYzvwpw3eMyw
 gqKoXh4dSr4gRcuY14w6A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:8K5XYIpq5hU=;vHaXlL4w7PURllY/EPrF0tVdNxP
 +eArsG1uS5jWeTtqUoMEwSzNF5MBL2zjUlblWR7aF+92ehFwdFW80vEaY+SAzNHgTelFX+hgN
 i9uEWQZFNjAHS7jDM5gJ87E43qSgbFeMXosVj9Hdv/xD2vv4RQwo11h5o+wze9GppUFv0u8lU
 6/JS1bvdSPFrMraOslkK1NNUI8vrcXxbrN+KhT++i4mREeP0McBTArn0zP20HUJGeVGiSzUyE
 /qHQQTXrkrCKhd/2aFSAfeZsaG3+Bs6GhmjWfqNkaq34oVUJnfmBh63+Ho2ovtD9sc2ms5iW3
 xOKP66Eoi9AZ6Nrch55d6edLveWDDd2XJehAgh+wR77nBpK7FvKTZFX9geOMprdIqtvHQGqec
 kVMrlwuSw8eL7tI2hVS7sN+qRabRi7yn62XNw8g5TRpCe0QK0uCfb4JCzWvquPEsJy8mcC20P
 VaYMvzjZtwnquNzWdSf0OS1ZLnDLcn1FIpWSbJJGIGFvsNViWXEida8A5T++3PSxk8Vnygj1s
 zlj1lZQt4yqmBcbx0pqDvVQA1UhT+3jl93TzLbbslDFUE9emzhHNdkmsWap6H4crGzVc0YWdz
 4hODHhkI/3UkhcNdu5piyWg6k3OdNX18PlJv3408LbCr/vTNVhTIsEksTIvPel4oOrXnur0hz
 hJJmObgKO6M2k9/KLF/mbrqiNPdHP8Y2b633EPmz4kPQtrIR8SiLE9a4j6DrXHSZ7yJedONRK
 tURNKw6foHXQ/cvDZ+fKJMkJP6hf0zKqzlzCgbI2tjIH+GyDC2ijIBtMSsbXKWcAb7XhvuH4k
 Jw2vRG8ci1nHilcEdiG+PvLzD00RAoDwF380BfvFKCJNfbr2+7tqymLDpklPiHVLnwQ+O1cDO
 K8tq52pp1cXQc7p1ivJk1hRypA0ak5YlZaO/bc/aznk+oIMdaIlgSn8bFp3o9SgTcKB22D7TC
 31YGubAFhmtv+pMUmMDDD1sRSUfjn3hiO611TcOiJGWAv6Zfopm0uIJPVx2EmKek/ijQFxcmn
 CJsPZW5EywA9STo+MkVuw9robFzsofiKIppeFaPPQA3dGMn+90TXJZnlamGH4dqB5NshaoPzx
 IbNk7wzyJvBf16ctldM3PoiLPjkx+UkSVXKqzlFYLTpsr1Gh8qJ8IzsvYhSeoT8eazJ7Hrzzm
 gADf8m1tcn1xrY08apJGcMfcgZLEXxiVBNMn8/1GZ1S2p+aFnX3nQhY7wipPoAG+mG8n0Keld
 T2CioeaLXAzUOebpF2U3ZIE8hVjYr+rL7T8Jc2ho/88rYCZgWGlrHtY4jWl2OIdKoyVADtXId
 v4MC/FdLLyj3P96CVZ4Xl+EPqMFRW5zZ3bercTK5rgUFFK4MvzloinksylYXCWL56e7qoPUt0
 6HoJSfANPKYqGk+jKZPLFn/QPlB5fDTPQqvsNn3j4FBXaMF7fcIPnefymGGJimUZbE0E2q9rX
 zOeyTRTQbyLFOxF2KUHZRWfpYixs0YAopWdjVF1otKTzq120t8jyEBkAoWfN6s2RAN3BG96j/
 OwjmU5OITDK1Dc42jM53R5Jffc8dTZytwhsu80AFx93FxEo1+D7BlbwcGHTDYr7D/bXBUZepC
 CrYEmlovzJ3OzYfzmugOgTg9xWI+rtN/9CfjesxTdhJawrDtHN54CSbuB6kqcJWqawmAb7lJP
 FXuFo98N+To31MmJ3lSAHN5INma13FXgqA5yFSj1r5mMSHvB+Mt0CgmArA4ysI6IpvkRdyPGl
 8h5FxavKFCCICrFI9Ge2W7WYq5kgTpuFG4VdnzcfXHoaeJ+pWdT819Ego48dPbY4tsS7Oi5ed
 C0Z7nlGAUdSrek3kYbwjMsBkO7hxMV7hRTlo2/nx0BeDxNE/M7aB4Ocw4FyAvOubQneVISjqr
 zr1vSRtHEH4ZhTy+ICoruU5ePprinwaMPoGARyyx2aLOVxkHciH6vlXYm01Y2ch4ifS0Emcu8
 tzbdQFM8IzjmKxfaXNiUv1gYdnCREmpMrXiDOb30aB9uCV2khz/4osB8JPB6uvAK64wGvBuhJ
 CpbqJDy+VmCEXI7PfAF0uKfhIq0hZWe3Q9CBwdsiMUB47W3k4dvc7i9DhReB2YUKNAIQ9f34z
 sITGjq923rXqMrtpUwyvTag2HbYs6eUOA5OllX7GjUzGPk4cAIa4jJu/xZAyXntXolaILMI8v
 WkaHV0Wu4EtDTyU0a5yZ+xTtBL73kmja6BobqeSnM168YaazBCh86pwP5qerAf7Zdra9hEDca
 9Gl1sW5+/uf5cRJbbdG1b6NaRdO80lhtB7ckenhjk0/7tk/U6e7EexoU66O21oVBns354+sJu
 st47VRVf0EtztETRbtp+KdIeMn9h4t0ix8RTS/v0nIkUaJ6+KEXS/dN9edvglmti0zntXAFlB
 02DAiMnbonJoeUTIR8kskWasJhm7lUo0l1cH/iRNDyyPW/oxQG+hQhOWjCRyjlcVqHU9OKnLa
 tlayIc6vSCk12TfPGEdtujPM6azSpjTkNI4UQo6JLXwKUyhrJDvnf1LID7tSYdjPyQ1OgRn9C
 G+7VODuw8Fp5r76eAf0pep2whwR7jo/KcL9iq9oWQVRPcluphKvjoyE6iMgj7ymxELzLv+0j/
 N28yCB+TC77M0Pn+aSm3G+12iNfbv8IxkSjIjM5kTEHeFpu6EKz4QxH9gg17zEewqAB7etyVB
 IXwNms+NQ/+U9pr4wYXmO+cp9FgkkTIWkYSjxsIHXpHTaw3VpDxu8D1EibcQsgtE1TXVjBBrN
 uW36s9QHjwJXF6VSrq5+V+nI+jNsBaxjXi21ZvLKYdJCYgEETav+UWIqr0ohUL6iNiA0MFNV+
 GSPRf3ETqfNyCeQ4EktNv8dL3M3HtlfqMju6zJMJ3LIpPRyzaSPPmJimQAL1slMtn+b4O5OS0
 vfyyKdKu9clIDTxIkunrvtXpmWV9r2tr1yv2oF4b66zox3kOVNibpueQntTiA6GSursivfjSE
 dYZjnUYuHjklToDxACbJi/ozqaucNt4oytB3AbBUn10y5Gdy6s2saznGhDn4A2SSUFfG8ecCW
 1r6GXZzGOzrJNgFjC4K8IE6wGJVqX1fClMbUPEjHP0ByBMgf++mUztfn4hDQ0M+/VR56p5IzO
 wVeOUXu1YDSjGgfta9JNVQOT6xyquzWd6llameGsPREq/n+Yo5i207NL/4BhI8Rj4HHkHwOH3
 L5pyOG3TCzLImdqhgvBdF3U121OS8Cc5b46/LY/G1IvZ8Dce4f6svs3wjUutm7tEVD48nyC2f
 Z1pTtQJv/s0gVOVd+rd8S7vMt6tNKJcWbzUEKe67wspPY7pT3vRGlYaL8BPSm8MS/nwJlTWW1
 IS3xF8OGFYbaCwQD7FLs4SKMLweBuhEZQG6Zts+TzNiyz4u9Gy/QMJrVYzJS97AgbAyGeyBbX
 C5F5g0sNsvZge0HenkxcWfaOSBdyMT5wPp4S74qXyP+D3UOwJ7cpUWZkqlPcNSCkZGcMii9yh
 DZy+moa33nfqgqRl58QtltvlXa20CR2FBN4hGh1+2wXgZput2uEdAkV0TTg6MIzbmbxdx5GNA
 VVlMO5hyrDIuhvdJQEG2bRG92KBCME+i5BzmXC0dl9eMY0rlgd/6keM+ll9rUjxaHvtxSO3df
 2xLRZFafpz9snUquINYWLxfN6rr/NgIywAYK5s/+iNT9DldOixZRr9CFByQo0dWdxgFLmXQWF
 A8ERK/ZfsByhqK3f1ZojJt3weZUV+WCBRHWTuKYPIUuQOMQktIqQ4SFCnUC+Z1Dv4H/i6Zhg8
 utwdPu2FAqZ1DzpcVprlWOFmFHPl4FlX8SyWVMrKksAdlqWgG3V/9dSep6leEfUbG8rbcmPeu
 k+BxkQN5TwCHrkIqEvAx9p885ANkd9k9RszljtWUBggV78HOIQUNE9/eQP7Cw7O2L4rKbISVr
 Q+x17dVTQ6EJnjFdtS5CY9YO/YQ91PCGWUeLHre7Y1WjzOX8zC8JrmQm55FbWU2SCswHENKkG
 hoouXvhnPAnOLBjK3pcIzXdosvitjc1CsttKHcWMNpl/mFH8d+IZZBIGoBAaJcbGE3+9i0xiv
 WRIaTqXOlrUI0vyGJ9cpnVpnehG71hn6INhQ3VE4rhHwCE+j0gz6yh0BjLcIS3PGIoQ39AtZV
 opmN2ez8acVqHP4eXE+HXKGqv2RtOjiXGhbaRedKR6Q2OPHcGZ1teWOympNg0UZINCeivnGyF
 v4j34mSaa0uLR4Z5wWtE6IT0nB8sWqdzfKpmR8WKHjtgRSMKWaDFbi0Ep2pizcC3y8/MMe+Gj
 3XokMVZZ0xmEJqhvdTwY+KVuCGxeXxvTipGKE23Da2FP2qyMIbCJuA6BG6dLpGox2AMPuNMOB
 qg8oQUGerfECe9yU5iwZtgJKdktgrLDHbiI905Xdt15/jOKtI0qQ3rFamQuXGR+GeQxng5Y64
 C+qAc2ZSuQaWSorsB0PABCextVOqAcP6p/21MzDv+KOeMgtz6XriEM0TDnHeh8gdpBpRcBy9E
 3ydwdOOmyF+8jK8McnRI6caLUDcKJCH1pqlNuBld+Z8+Sb7qB7M4YV1lPf4zUvKaqiGnGH81b
 j0+GB9ERVnntSddMQb0WD9MZVoQH3S9qNHBBlzqzpPRHy7Zer5PXDQWWg7B82UPJjN49WchsO
 YXkaX15Eg2/sWqUkNCPq2c3NBrHfvoljqTSzrkHzY/ZF0gu7Gxy/LtShs6W44mz7pEWZr/GK3
 wgI1m7H/kzmxms9hccJ1BC3anroc0lTG8MfKbVJ83RTKVz5rlPDuYhTRmIraMbNgNzbIuzFLS
 IZF/uVUKgxrQbmxG4ZWEICr7mqKHj5KuLbyKUQnNXJbAtBNd+sYRlNcBd53BdQp+PESDmL6Bb
 CM+nHQdKJly+VUpt8zAZEu1K5vBq1+QNUDo/SWqjLnMgEsgTvUOOMQhWnogl459eXcMKSMePO
 XL0AL5r+EkPKTNYFBpCzBudncmD4f5HtJ9TgbQXKmdwcb2K9kogetQQUpI+61CwALyWqW2CbT
 wcfveDbMybHUPjZAT9Qdi8Yy5vGCXSO5nUBBGupqmlL6br/Zxw2GiNIE3CdjuPb0d8utUFdPf
 t5wGmuxEhQRR2d8I8GJ+rtIAIuq3KCpk5WOlslTw9mgr10C5iojLHTXME/pqiD9aasJ9Fnr1u
 Zm2UIv6BUet5jHA/9xW7Obor/J6uKqRzyco+uY/R6h0qHiLDwbwMCaQ5ASPj/bTOGU4Leu6AB
 rM2K8t7Dwy1U2Z4W/BBV0+ZIplsB8+auxLpMvdVAn+syAD6Zez6O05jgiRGyrIZiChBkSzH50
 RtfKv7DqFekEmGm/4RCBy87vcXv5LS3DyowJk28m60lIKNbIi2/3As5uZ7Q8p/adjd3xgUeGc
 uUBkSKwDP+rWvswXivb8zG+l20PBvTRRYM6OpbTgMsqdTAqtOi7qefNSDEBYlSoX8fadWnCoG
 ugpVP14NzeHt0HHJtAVRuTOTQSLiXAJVGtFNTswJIjIaQ8SzGr3lqPaavAzz5soG10Ug4J6O3
 08X6Lr9oFE1QMuTHlln9+caamUxzTw/UxyS26XKy5LZEWEk/WsqA3s40/4SbwGB5ykyjR2oMw
 JDsT0jJOu+iqJVKIp3XmAp7ccgIePy3zwo0r7Dy8KVyLl5nNEaz0udE/VKFIv41kvFFh3zCUf
 sbAdq4t2tlgNtk4JBxYJrofD7HSF7eU86C4nzZm2lQa8aFMTx7W6rBI+uqwEl1mBh2/ZDdtlX
 dwktbHAecpYvEVQtH5Xxo5G4BbZtwH38vYd44ib2ILTMy5HmlUkoaj1LhjfB/D7Iet1SykJ0B
 KNbE4sveVqfG3v8aVDw/WgafjiveLmcqITfC568ttzkOwhenwU2cb+hCUpvIxqNuRl01tj0Fr
 NC2OAe6WcI/WnlGS1EQktSMVfPMg39EhIVe8dq9nhFzcxMeTXPIRaXN/Kes+qVOxowiVF+c+r
 wJFqSaAeATcMJAAL26iI7MPlgWDGBXP50NEdsHeNfOhhndBJGJiZxtQA0dbva0pAmcn8CFCnq
 5CzHuLh0RQUaYfkaa/U4JfT/efVkzYvGsgW1+w+U02Y1VfIP8csYR/zv/UYUrDLehsZcApUl4
 zGpkaDGxwO5h0n4aaqWuH4tQ23yCsGTiGGwkEZgPlwlAM6XkfxEEP1xoTyn7QEv+YzHmclr/w
 L0kuoddNm6J0FMdKbFMRCGHn0NCldwFTG6xOTXkjlcUB56wpDAvsTMSpLv4Z6wQiYLLRaDTEI
 tTl/D0VmPpi4jdlxVO5Z9ry2ryPVdAoV+MXsOcoNbOHByuQ11L0/zlra6GjitatRI6VdLg80Y
 4PE+5L5k0+/TCFPWYrkCFzM9HH7dkMvfI0jBJDG7phFNn8W1FrViojvKYesMdRwh5n8Dpg63w
 /uXY1b55CnI3jXKuGtF8jbhpxLpmli8kntDg3IXIKVOJkIXSiZ+AkZFZiJ5B/Grsu0IDVQOLN
 rCP900xAChCfBMb5a1UBz9B9Nme5nmQkA6MxRTD5miCN2hIr7DVhM6H1INfawhhPrRaNR+tZx
 bvOLQmxtBFEm7CRmTktfK4PI34776kuIcF5qc3K+dTQWbAMUx8dnIhCJF8X8aJrBqKHZqMjy4
 7HI6EVRndDXSsJcK6HEuzyHG21q9VOuCz2wj+kDbVbOfSBk1Ut2WcM1jxF4NMBnuyvvYqR4Ts
 ybmU+4aCYTqAQK5RDatv0F1kmfdjDS7T+ieLcqHsmrXH8ZWLlztLQWArscwINpdBLSAzWmgVD
 fl1rCVJ1+MZ7c3IZsRa+GElCtiQUpiDku4Zv9YhPda2nE7QepF/3npSTrB/1p6mfaEVZ0MiQ0
 wWTITxjciphD5A5TM9cOKSmJebKMPhjYKh5GMHb/oIvLHbp0D8tBhzdVj/ovkGxnZwy1oRnZi
 h+xTSlE2LQVf2AGACqPPCVZF06Hrt6xX1MykeiFkEFKum4+0ABKvmi9gpc8+qQzZ2PM2AKy0r
 iDf9hcFKM/cI46cwULX+4M3gIxeEM9Z1FtoCFJQ0/JS+pKxNeBIBLqDmgOORrejmEjD+2O+Cp
 pczq+zKF1yA1OwzcoCa4s7aUmJLcF/f2JzaqzSv4ekC/Jlm99syqrvJ3tDfFCCnX0jqg1/yXI
 nqQ/pR/R42nG7Z2hbQmUbyiOqQQ8cNwhlD8UbwMJpVn2oY7oWoyhuUIvsQI5xp5uIoSdc23TD
 71fWFbRUtVy3sPLX2qqVCXQcwQ/wLlKsF3PZpzY77oPN2tbIJ0sF0thHP6f3pqXerQmp2XgFF
 OzSMGPIbnzrcLKrhlm7eS05m/Lkj5dOFXWMjIGFRjfv8TYcsmB7SqPgF0wWUYiBpbnrdn9va/
 rCTTYqtrxF/sTM2ZZo4ZcpNKHq7bvcL0d67mCVDBrhB3ww==



=E5=9C=A8 2026/12/25 07:15, Zorro Lang =E5=86=99=E9=81=93:
> The nested-seed test mounts the seeding devices (the seed and the
> sprout turned into a seed by btrfstune -S 1) with a plain read-write
> mount.  The kernel refuses to mount an all-seeding filesystem rw
> (-EACCES when rw_devices =3D=3D 0), and the test has been relying on
> mount(8)'s implicit read-only fallback, which can race the udev
> device re-probe right after btrfstune rewrites the superblock.  In
> that window libmount retries the fallback with a stale guessed fstype,
> so the mount fails with "wrong fs type, bad option, bad superblock"
> and the test aborts.
>=20
> A seeding device is read-only by definition; the nested-seed workflow
> makes the filesystem writable with btrfs device add.  Mount the two
> seeding devices explicitly with -t btrfs -o ro so the test does not
> depend on mount(8)'s fallback chain or udev probing at all.
>=20
> Signed-off-by: Zorro Lang <zlang@kernel.org>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   tests/btrfs/162 | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> Hi,
>=20
> I've verified 10/10 passes with `./check -i 10 btrfs/162` (vs 9/10
> failures without the change).
> Also, a fix for the underlying libmount bug has also been proposed to
> util-linux:
>    https://lore.kernel.org/util-linux/20261224201352.1370907-1-zlang@ker=
nel.org/
> Either way, mounting explicitly in btrfs/162 makes sense on its own
> (the test targets nested seeding rather than mount(8)'s fallback,
> and it avoids failures on older util-linux versions).
>=20
> Thanks,
> Zorro
>=20
> diff --git a/tests/btrfs/162 b/tests/btrfs/162
> index bb70789b..63e54065 100755
> --- a/tests/btrfs/162
> +++ b/tests/btrfs/162
> @@ -39,7 +39,11 @@ create_seed()
>  =20
>   create_sprout_seed()
>   {
> -	run_check _mount $dev_seed $SCRATCH_MNT
> +	# A seeding device is read-only by definition; mount it explicitly
> +	# read-only rather than rely on mount(8)'s implicit read-only
> +	# fallback, which can race the udev device re-probe right after
> +	# btrfstune rewrites the superblock.
> +	run_check _mount -t btrfs -o ro $dev_seed $SCRATCH_MNT
>   	_btrfs device add -f $dev_sprout_seed $SCRATCH_MNT >>\
>   		$seqres.full
>   	_scratch_unmount
> @@ -48,7 +52,7 @@ create_sprout_seed()
>  =20
>   create_next_sprout()
>   {
> -	run_check _mount $dev_sprout_seed $SCRATCH_MNT
> +	run_check _mount -t btrfs -o ro $dev_sprout_seed $SCRATCH_MNT
>   	_btrfs device add -f $dev_sprout $SCRATCH_MNT >>\
>   		$seqres.full
>   	_scratch_unmount

