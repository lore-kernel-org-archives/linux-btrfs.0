Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447595;
	b=oZZvfMzvIOIewI7a4n1sDocXchjIJbJvlsDkcRBr4Mkjq36LCzgOlmeaOTxIfnEAXh/s
	 bAgUYVweFD9vQQgpwX0mi6eNC+UcxLANHoBXccDNvjT7mcKUynRJE5G4Zl8Um3wvrWUhQ
	 MnVsBQBq6h8w08s6WDVGaHjWF4H65BmQptFrkyVvE4o5VFsepGu5exxu1034fBafxTq+8
	 zmGQ00UwnNutm/uVn35rcxVIB4bey5K8D4lpk/7/IpOmfxv+guyr3fSf1jZBdoTJYQlUP
	 UlMMvG67R1ilIUCQgllQ6krqlX4lfBfpnDnI0HpC8vB4yFC2xm7TmLDH4dGQH/GIRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=OUyV48BTCB6KcVZVc/BFAC7d53lvcpUfSBKoX0GBa5Q=;
	b=g2CXfmCVjKbnJm9v5RLbea0DpFJJWJGpLfHuVQYgx7XqS2vh2jk7mpNMktug+A235dKz
	 oF6B5jMXo5XN60EVd3BsMuOsPH6VRw6WDTx7046G2wQ1Ogv9f6AYfuxUm7QdNM53IrCap
	 4H8a4ofF6dvMZZ5wtSccNnEj85SlM4dmysvnJqLLU6ALxQ/URgAhdIV4HAsRxTmNiApAh
	 3agCET9yq6E0e0S5DJjE3S2NvSsvnc5rqmk9JKTtcnkTmP3RS1zP6k2V031fz4T7DxbId
	 bGUVK4n6gW4EKcHBGYj79MNUlvqPROlgHyhQgt2tnAxPuinvB8NfaZ8JfKDPY0A4Q1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HmkiIfhA;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D16606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 08:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HmkiIfhA
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so47368255e9.1
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 00:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798447594; x=1799052394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OUyV48BTCB6KcVZVc/BFAC7d53lvcpUfSBKoX0GBa5Q=;
        b=HmkiIfhA7+PszlecIRbkjUrLdTjk1HvjDZ9byPgWjBt++nmWB8pb+1U2CPGGQ2iQms
         ebWLN2/QTI7Xq1vWORN3rDAX5mWsHxQOODM8a8n89ToWvdLJo1YVjIL6A/gMzIpOJHCt
         fp7P9K1jXgCfrj0O7KnK1a5URG6VSGmOKxxwjpyR/fjFRwkiqEf8ZV7jbGxrEVxWICne
         PaxJUahZZTAIBMNpbppZssBR/iutqlsi7Z2bRfD7gTAXDQjH0Co+FOSZpjkE5gi7Mwmn
         iQuK/gA5dS8/0hIoT1GGSwor8IjVhakfBQucaMEt0bbANdni8ty/QRyAvLjE3+VimZMO
         elZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447594; x=1799052394;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUyV48BTCB6KcVZVc/BFAC7d53lvcpUfSBKoX0GBa5Q=;
        b=E4z2dnZ2Gj6k4DITupZYDtqmjPpgithwxbl7E6RhfeRgA9HcB2n1/UnMdN22QzNcMU
         xyjjVa8qrvLJzMxD5dgLBMj9FVm8+MZLi2kxkRhwQsCb9PQBvo4gAeLCa1JsWQCkrDRt
         BPlvukdsArtd6bGfzSx0WOWYZw51glrQDflcyTHTz+ANZfrInlSbCpGW3huIrjGPdxTp
         avIlO5qR70AVm9U/JFIv25iZgCvEFaDMcUyiN0w7mr76SQCbgIzitSZyj8JPu/wv9Wkg
         kaYV9o3izlZjmlAyPVsuhI7cXOjCNStJYcn1Ighn30+nDwFdOhHvYBKxcoof/F51bf5b
         dnLg==
X-Gm-Message-State: AB4q+uF4yr+PiT6+OQwCXxrHWUvSpGd3QOcAOeCXuq6FIBKhkQeAmEYl
	oF/06DAxd7fBEwg7Lrzp0UtcdhZlWwoecQnOxTCA3tD0ZzLOIfDAlYKU2+FBl/fzP1HBo3jXEtj
	tv4xi4iBb1w==
X-Gm-Gg: AZFdTZcpPgNPSYnNtlNeV82oc4sO3G//gRv+Vp2MqBsrPel5nCuS+dY5MJjen0JCVGT
	9L6dNY9vz8kyfanhzKKSx2mhbHWXwLp0XOSgfoOv2Avy81i5uq+BbYzJM1Vhifd0C32C6bvkUZY
	0ZmxMJorrte3gpeTjGg3biwiwKk52nL/8AYX/PAaqWxhcM55ZHklxQDgztPYwAjBHFiUtqyAXBe
	Qhk36v1oTRw7b/5QbqFXc681Bew3L/nkzbwPolHLEXoMphRKM17xNChzQFSnnov8AZuMYk6Rt9w
	qOCKlMwEYS0j6L1TzLf8GzUp/YKva53zLwxHYdxKyPyjTLhb9tws8ZymvwOpEZSDPOwSkKT1Xh1
	7lnW/p8CG1U0nVJ6iLE9gfqdV63ZC3bCwt2LhPMTcMS3nnkgx3nYLV0rDXskIfL2Hp0c1quf0pS
	wb4e57MLFUEsIjJrACnnvl3pcveOpPqrS28cWqFZD/9k7k2RFqlJVZt7SXfkvs2vuEJ9XWLgJRB
	D5HAvsWM2qZXaGZscxJPp6sT4MHvicaoZZqx2WKFW6KZu9IbaawfWhonH2z0s54lViqPWYzUJG2
	ic+6zS0Ly8T+l/c29v8bCLMHC1y/lCeiWea2RPKnSnQ=
X-Received: by 2002:a05:600c:3e0e:b0:4bd:d23e:5aa3 with SMTP id 5b1f17b1804b1-4bdd23e5ed3mr290355705e9.15.1798447593679;
        Mon, 28 Dec 2026 00:46:33 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm87332678c88.10.2026.12.28.00.46.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 00:46:32 -0800 (PST)
Message-ID: <140f5c92-fb47-42bd-a288-05a703d7d9ca@suse.com>
Date: Mon, 28 Dec 2026 19:16:28 +1030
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
Subject: Re: About future RAID56 + replace/scrub patches
To: Christoph Berliner <caberliner@gmail.com>,
 Torstein Eide <torsteine+linux@gmail.com>
Cc: linux-btrfs@vger.kernel.org
References: <1e70c733-ba0d-4051-b8ab-fd6d28419c24@gmail.com>
 <20261228083536.376545-1-caberliner@gmail.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261228083536.376545-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/28 19:05, Christoph Berliner 写道:
> Hi Torstein, hi Qu,
> 
> sending 1, 4 and 7 separately sounds good to me.
> 
> I also have a prototype for the write hole, and the COW part is the same
> idea: no new data in a full stripe that has live data. It has 12 patches with
> about 2000 lines, and does not change the on-disk format. NOCOW and prealloc
> writes are simply done as COW on RAID56, so there is no journal, but the
> advantages of NOCOW are lost.

Just no, my mental health is already damaged by the amount of your patches.

I will just give up. And I believe Johannes won't be happy with this either.

Just give human some room to breath.

> 
> I could post it as an RFC when my tests are done. Qu, I understand that the
> current RAID56 stays discouraged and that this will probably not be merged,
> so it would only be for reference.
> 
> But RST and VSL have no release date yet, and until then there are existing
> filesystems with RAID56. I think it is good to have the patches in public:

No. I don't think so.

> 
> - for users who want to apply them to their own or an older kernel
> - to keep the data safe until it is moved to a new filesystem, no matter
>    which format that will be
> 
> Torstein, maybe your journal can go on top of it, for users who need real
> NOCOW? Then we do not have two versions of the same thing.
> 
> Would that be fine for you both?

I won't participate in any future discussion anymore.

This is the worst holiday season I have been. Just spare me.

> 
> Thanks,
> Christoph

