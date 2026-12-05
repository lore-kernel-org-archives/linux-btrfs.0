Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511172;
	b=O1Sff1LJaWU396TqYTK7IqPMYaB7a1osIlRFdK5K+5eQZB+7au5kXitS+T9sGbW7SwuF
	 YDVQoE8JrbJZr+JMW+5lxQd8BxUCD9PbtFwoomqpGF8E1Rjj29kX39Agm6NPm2AYY17U9
	 wLrx+FB6qdMnpHiIoBZRjnNfWP7Dn8xIkS6HAY7fjIRcYAwHO5MR2ludwnTrO33/YQJJb
	 fdva+2hxERYTbx3wALWnT32bwdH4pRxCSk3uLt4t6w+mxCWFv94Ciao+SwX9Mn29lwPW3
	 8p+CKfnUcakzt6Hs1GJLClu/nTyhFoaRH9KvnQ/EmsLEOgiIRlup5/yaN844X9N0tSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CSy9eupMk+fZbttj/emuhQzkdwX49qokliX+LryvwFY=;
	b=rIYB4Lr2ihBjKB7bZp6JQDblDHVFjoOLmBUkAk9cAar36otjzOETH7Yz+AK31vRMp5SD
	 S5soO66z4CNCbmUG43W7ODcEVjz+dBMo7YWJS0GiwYPkSX06XAgzuySHg+1d+95crQ1ya
	 Z9679N5x55zQcvhu6/1SN+m2d4/tXva/kZ6sf09fOrFYdc2bbEzFY9V94+VrfWBU2gtWo
	 AETWS4s26WB7q9E6FTqv9VpVl2ss+E7nSuuexoOKCMU+Wyydq9Jkj7yFUNvMvW+lLebtd
	 HUxajE6i52lc3RV80EcnPbw51zT3YoKlS1GnfpAB1N4Af0756GDF+Ajmh9iaY1RMV3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CqcndK2n;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120D5606A31F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 22:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CqcndK2n
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so13625765e9.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 14:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796511170; x=1797115970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSy9eupMk+fZbttj/emuhQzkdwX49qokliX+LryvwFY=;
        b=CqcndK2nZcyc9boM1fyZEF5mZ/litGMVRJsG4LmZjkGpVTCLZoixO249NPe8iixag4
         89sTxsURzSCCxS7GAok4lY9Wd44ttRXY8+uDKfEajG7965qAFMI0s0v1mEyZrLM9SkPD
         gCUBZdz78/1iRFQIVSSgkI2hzmR2zj5xvxnXyHpwADlYsDQEtO68N8fFSaBkgEq/SVla
         LmI4cIjZd5pIvmx3PvBvuW+5yyZNyWIF0OXTGTxOkNt31YyC3T5M/7Osklg77G6ZBtUf
         6ugUIPAZkWFng80ZW9um1MAfdxNA7OxUScq+Wlsnq0NqUNgIe5FZuHRVZssnNP1k+oLC
         rPGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511170; x=1797115970;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CSy9eupMk+fZbttj/emuhQzkdwX49qokliX+LryvwFY=;
        b=lLNt4W865zCx2Ve8iMuznKHkhAsRbitAaXoF5XD7fFwsyFX9tvQY2YIw4OuRW+Svr+
         c/3kkMfnnYjwr9yyuD2azXRxuNV68vGxI4Up8oCorTZfHXy7A54Rqpbzv50WyHj/q3HB
         I+aHDnKjXpXlHn8IKZ54t+9hFc/NI1CKa9EWLuuHHr6Uaen6FRph57/HH8zclGLrKU4F
         CZGkSztB+xA5lWidB9xk+mTHE2EBYLyYzfwK1G6LaG/ICK9Y+j5bYeLSTC/j5Ly3plJ3
         W1SG+NLqHyZ5Q4taJCporQyABmt9qbUmvcUdgQpiIWUpeB9a1w1MSLg5YgdTCQ+x6N6n
         +QTQ==
X-Forwarded-Encrypted: i=1; AL+hErFu7cd+SLh2NDAoP9+Z8pj9uhPGb/jFm6MnlbGUjurhgEilL7KSomKJ08q9NHROz6f1E0N1cM9xgl9ewQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8IJJpgfPGhCOB26+Xut1SyehGPHE7z1T+/k38mGDd6obcBQ3/8
	MIreBSh3v3BmgmOAznOcJE9LC8np08w7Mr0YIMIJN53AOn/3+vFH2YSZ+ukNhlEofhbEsDSoqDB
	gg95m6Wk7pQ==
X-Gm-Gg: AZFdTZcHUZbQQ9M1X3TR6i+Mnq3rrIqNBuoO7hBk5akQlGsIqNZMew7OpJvC/H12eBM
	24OiAxXOHqz7Is5FoK+4PH1ChaKuc0GJ3MLVJMas3Xd1lkdpgTRP94FuZisgZuDGvZuG6YpkQZd
	RPTsJ6dXsNu4MbScaXmswef6AVZ9jg3J7hGzupIfazf1iTZHm1rlyXQf045PYwq9jRcqo0XzMDP
	Tye6NPbsW8qas+K/LThlRafpc+LnjK+uvv+FBwEe6VVMVyiOL2BFJvtt1690/nv2pwTTQ9ctC8K
	5+5c2+w16+xTGe98mwUBEwUUtMcKTafWOQzNizC1v4Gm0bS09F8hMFzLeKA980vqYRhXw/dSgnL
	0MRNJdB3f/UyJUvf1a9mt+bTyfyaMqkI5oxL9wmNlrXCEUrYVDsnLt9iuD3LHwOyvS/ZWhcnNkK
	rmp5ue0JIeUUWUvZ80fO4bKNhbiETJklBC18537JxJJuNS/VjZ6zqqDNkqDrFaaN8fXcFUY4p+S
	/HvcztI2n0BC/PfdgOFC4MTFjFnJ0U8UXH/7MruO7+ro9RJAQmq4ORRsew9iy25hLIxsZgjIEZh
	ih+ZmWV5C3q/EU83qe5d
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr134141575e9.2.1796511170484;
        Sat, 05 Dec 2026 14:52:50 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm25137762eec.25.2026.12.05.14.52.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 14:52:49 -0800 (PST)
Message-ID: <741da2ef-2e50-44ac-9df1-901ff7011c7b@suse.com>
Date: Sun, 6 Dec 2026 09:22:45 +1030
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
Subject: Re: [PATCH] btrfs: remove pointless prealloc in
 btrfs_add_inode_to_root
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 linux-btrfs <linux-btrfs@vger.kernel.org>
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com>
 <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
 <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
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
In-Reply-To: <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/6 09:16, Linus Torvalds 写道:
> On Sat, 5 Dec 2026 at 14:22, Linus Torvalds
> <torvalds@linux-foundation.org> wrote:
>>
>> I will explore. I can send using b4 and the kernel.org address, but I
>> thought I had finally figured out how to get around the gmail
>> braindamages.
> 
> So it turns out that it really looks my message went out properly as
> 'quoted-printable' to gmailapi.
> 
> And then when gmailapi relayed the message through smtp.gmail.com, the
> evil and incompetent outbound MIME canonicalizer at gmail decoded that
> quoted-printable message, saw that the decoded patch was 100% 7-bit
> ASCII, and decided to strip it and send it as plain text again.
> 
> Never mind that that also messed up the line endings.
> 
> The solution may be to be to add some helpful instructions in Finnish
> to the outbound email to let gmail know the errors of its ways.
> 
> Does this finally come through cleanly? Maybe we were just always
> wrong: the lingua franca of the internet really should be Finnish.
> 
>              Linus
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 95c9530554d0..65e1c9cd7f2b 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -3946,7 +3946,7 @@ static int btrfs_init_file_extent_tree(struct
> btrfs_inode *inode)

> @@ -3956,18 +3956,11 @@ static int btrfs_add_inode_to_root(struct
> btrfs_inode *inode, bool prealloc)

> @@ -4186,7 +4179,7 @@ static int btrfs_read_locked_inode(struct
> btrfs_inode *inode, struct btrfs_path

> @@ -6791,7 +6784,7 @@ int btrfs_create_new_inode(struct
> btrfs_trans_handle *trans,
Unfortunately, still the same line wraps, and still fail to apply.

Thanks,
Qu
