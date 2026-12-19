Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797657848;
	b=1FKZ3YVpDIQ/UWgftwJzgC8q0dHGYJH1ypOjwntSAZOLXyeSvwvpzfExiJTSc60B3AEN
	 r4jZn2ke0LNDYChCN1jTaBg08yHWZzS8Rh6z0hAdq+nnrFjmLL0oWFzsi8dBk+TJzA8i7
	 +VjHXpE8SDD2iAx1NCjlOpoR2YtAt1XDNe+zypIAuoQv8rVN3eT/5dWWu2/7lPwjr7H42
	 3EuSWz3fb5uTEyRpcgzwtB7Y3bohoMkW3Crm6a6UwtpICtsssB5JEysMgiHZmtWiBQEwM
	 OIXF7bhSOvgmx2GbSE2C22JyBRnmQvTN5IrZgPq2CjuPx8IS1PDXzPgWdDdj7lIixkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797657848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3tDeYijqH3dtyJr5wq5BA6zKpYcYmXlspwLJLP7+BsA=;
	b=LIQ3HdJbCxoYM68KjVF0oPzs/wVF7rVlrg7em01p7tt35hA9yZ4EBIBezK0emWmjEAsT
	 5r9weED2gu8YoJoLwthtAU90UsD7GTKZ9Gsc5hk8NiHvw2k4NrYp2HB3FeYm24vJCT5lP
	 Yho0JarNZiJxW2zGoXw2vNmhrB3ORzJCbQiRNe7AUJb2A+mUaXzQAVQrAxyslirxPr/GE
	 PVoNRuZ3FGvtkqfIs+zD0ZY+whR9KYeoeQGDYVlQGtjNXKJkZUrB55Nh9DHhEm+cMyhdv
	 fH1rAInylYeUExBDxA+fIKW3JTDJiiLofnogNJY09o+1FUqgCJThenXxzJnZE+CqV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ua4Waq+s;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC44A606A32D
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 05:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC44A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ua4Waq+s
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so21428615e9.3
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 21:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797657846; x=1798262646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3tDeYijqH3dtyJr5wq5BA6zKpYcYmXlspwLJLP7+BsA=;
        b=Ua4Waq+seDyIcJu6/3KwXKr+oeEoEhfW7XeWhV9+yIbCNZaz5+Iu9YpROWL+rqTL5K
         jSalarBPopW0kuWhT6CIORC8zb3mUpIqPozFGvPAZpPdsJIA30BWlDmQMYcYLLXvBmkz
         Ljmib4M+6/q5EHzP2ewr9lI0UtELeoUUI/fct8PSicgQ0dIBidTKI4kud/fQLTZE9GFw
         3Ic9IKr0gOdNApcYnOnHeC/v7m3Kq5dAv9isliZbRiKzWlFSYH2aZ9Ht16gUTTkddO8G
         kgsCPvrSXXoJL5h1ot17Lsy1L+WNNfFnk3ZwATEcgdcgv5e62/IzGlC0ZWtJC5s9Zz03
         Ptiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657846; x=1798262646;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tDeYijqH3dtyJr5wq5BA6zKpYcYmXlspwLJLP7+BsA=;
        b=q+NuMDM15XLcD0Dy9Fvo9f2llHXTJe0Jsjh4Pk+CXTbzREBA1+wZGL9eSc9YZ1UsrQ
         lq7cdRCpB7iuluuCUcUTLpb4oCNdpwRG8ZsG7Jh2odQvNurfqgfweuhSzexJ9Tqry904
         eWfN5T5bdOhzudy8kg4+a54EUQ5TZh6K0+hQFBjXfK1pCBsXkuYlaibNk+FIdGGGqmSR
         0tXTyKRgnG9w0njW1nz8uWfln3ePvL4kBXmiiET8zR5UgO/UeeQHCnP5jcuDAjyq3eUN
         s0QD7qVIZQGcWJxttE3p9SIpZhT9uxwOzIMfL3ddujqBhdZc+cLAfO++xWDvsM4SHazs
         bSCw==
X-Gm-Message-State: AB4q+uGI9Ff88XLc5ccmcWE24YtP8q3OY4ADtKIfhVUxTmU8F1310fWw
	EndfsW7d9tYJkjkf19QGWRgUmmIz9E8W50qsdxUByU6pToF79ctLv9N1wt3KFgsUFmg=
X-Gm-Gg: AZFdTZfTbHZh/haty8V4PVwpc0awznLsVC4TDWninAIxAFoiav/xiEG1Fd7aD4cxmkR
	FBtwKe/YA3wFVG1LTYA0AzQmuwmukluLIy1Y9zyjvFUPC5KjjcPdibBVG6cAVmlLYP/LvWNjkgi
	bhBVdhMcftkD8X3xJy93TJdOaAAKr3A5OVHY5ZtH+EM9XX9y5g9vHLUfIu0aMrL23U1V7pNT8oW
	fyY1d3gQsGlV0fu7DsVmT/qnyQbEfSyyIE1goHJMfych1sinMlrGYTlqMa7wXBFPLrpBj+JIdTP
	CfVY3IVYR80OJLR7Ay7vreTwkAw4ABKHkk9Wl3fjwUOe25hyoA4DxqTusU4X5UGTs4VIPaRj143
	ESz7msxZvrslFu8ZDhaVD1eWBuXYFLWk11gpmJu/0XBSZRiM4H33NVx71XTYs4u5VrFqo64Ie4q
	J/KdJpkE2nRlZKkh6K4UU21YQeLKLgNJN+m4VUD+ZbAcN9sRTdpjC6/yzNYeBURs8jeG2jYsFzi
	ZW86NUPRXilTiwDR4ogE8EpVhpvFmSArfqhpYcOjHa/MguAN3hpt/XUJXl3PwmUX13cy7+vwn5+
	b63Kg5kWmOZrPDqWhJKT4MyFOunnOA7lWNlU5AbF3dM=
X-Received: by 2002:a05:600c:34d6:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bdb256b051mr7166735e9.25.1797657846360;
        Fri, 18 Dec 2026 21:24:06 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b2125730sm525413a91.1.2026.12.18.21.24.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 21:24:05 -0800 (PST)
Message-ID: <72fc491a-2169-444c-8419-e95e00bb78ef@suse.com>
Date: Sat, 19 Dec 2026 15:54:00 +1030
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
Subject: Re: [PATCH v3 4/4] btrfs: dev-replace: properly cleanup replace_task
To: Kees Cook <kees@kernel.org>
Cc: linux-btrfs@vger.kernel.org,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
References: <cover.1787545216.git.wqu@suse.com>
 <9643263705371fae65db79947303e839e6c7778a.1787545216.git.wqu@suse.com>
 <1797516113.128322260eb59c86@kernel.org>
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
In-Reply-To: <1797516113.128322260eb59c86@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/19 15:47, Kees Cook 写道:
> On Mon, Aug 24, 2026 at 02:04:08PM +0930, Qu Wenruo wrote:
>> There are several involved error paths, that we can error out without
>> resetting replace_task back to NULL:
> 
> An LLM found this one for me, too, and I only saw your series afterwards.
> On linux-next, a canceled replace and then a second one give this, and the
> machine hangs (with a delay in btrfs_map_block() to widen the race):
> 
>    WARNING: bad unlock balance detected!
>    DEBUG_RWSEMS_WARN_ON(tmp < 0): count = 0xffffffffffffff00, ...
> 
> With your patches 1, 2 and 4, that's gone, and the second replace
> finishes. 3/4 doesn't apply to linux-next any more, and I found no v4.
> Are you still working on it?

Not yet, but I'll give it a refresh, hopefully during the holiday season.

Thanks,
Qu

> 
> -Kees
> 

