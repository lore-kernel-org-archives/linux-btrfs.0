Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977275;
	b=GlZJLQuKff0QAD/oiV9/aFVXgSXp0wzUCsrTdJPT8aIlZDebvCCmZUpXzJNySxJ1ZRYz
	 y/F3TiOd2sI1KTG7UO8OFkMDIEFh1BLevsgUG1yJ7/Cv+GlrY/Lf15NqyRwjoEVlznc/R
	 1/qNMw+tntIaZIg50lMISc1viVlohX251M5IsF4QdPI/77o4DUauYnIFuyrQv8lNpcifu
	 QDdeBND2rnsITHLP9DWnZu8DYnzFHNCXrL3AVgfokObpVMdvXwnJjclB3ZnJHXUL4Q8YB
	 Z1yz9gCnc6Z3DT0x1l32LPcoVAHdsEc1ODIk1z9f466W9dd2XT/4Iu2+vxAVh/FHeww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
	b=PI5+cz1JhTwBGm0PLnmmFmfUQTW4oNlbJVGmi6wsVKTT/R9pNj1chVVRtUOYWcjO7MFr
	 LdduJ6bDaw/riIvKhU2oOoUqGSN83HK2uCRTPoaFhldt7FERTXUP+KnYp0C0iLR1Lnurk
	 SvJK2WqVBOs6hlYoj/SSA8fT+BnHDpP0qS/zdt8Q6uoQx4zLpyWa8FG2KLdhpPnvSdsPA
	 8ozQmRD70ezlTkKZw4EnT9lb+BtGHaGU6ofXwDaUTzWtdmNcqJj35t2vTSR3aZdH7N8M8
	 3DD6IqSaj1tUkDbxsQRqIhnY1GC0dt2wTgao55z2lnGhXDfi9Y/59sD3XG7iJIzpUqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B85NdbS1;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC6E606A325
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 08:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC6E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B85NdbS1
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55435ba668so122394366b.0
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 00:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796977273; x=1797582073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
        b=B85NdbS13c/91f+1ZiS6C9pgQkFD0cWQ1iHJ2IDOUj5iXKNZZThoRQOnK19c8hjIPd
         y4M92zWFT4BwRvqVBkGJotxXoea5exKVsGQ2GerbKR6PcZOdo6PNVJsyK1rRY3Qhhd4X
         iZ2EZz8GZ5PAszWbVISNlRDupqcZJCCZQfNFlJJYqUgGNaBcUi/R7y52KomoKC2au2qW
         YeWPRlicph30IQMNibnEzxAhqHGU0kumku0/D+DR6sczMakbXNbKgREofHY6jD0Or5sE
         bq0lKAOZBgm1GL9RfGYoNuxzSP5uNFxmSLVOhNsm58IKqJQGjh8yr0OqmDU7Ny0GoV8Z
         i7eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977273; x=1797582073;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
        b=VZIZCfeZo/iPi71jJzKABnByBXDjHwPo/LWURA1shicoRyR+BjkmB8kww5wa1PTklH
         IgktKKQjZVSxhsZ7wkt+Y7fXC9u6FB5Hg8NOqa0nwzIJ8OYtVHvKGAdeY1T5Z1rMtmgW
         eBZRCXYmGEYIs67Ja0iZc/jJvoUfaacWJ6MqsC26CpKnr5c/Mg6hH0KtZ1lqLPBT2dd8
         TvUl56tc9LqLyTn3BJTWkelv5W0pfa0L2kHhRTIHcssrMqgjbDYBhT7NxxchVSqxfQLs
         6kDMAFmLyjEPA4JYGSOco9qMiRsHgN5/eHhVAKV5/clvciH9qs4Ym2E9TPb+zXNGr59R
         lAfA==
X-Gm-Message-State: AB4q+uHSMgjRsLAALUsfdhdxWEENrWfOjCGJqMcIpZPRZivpmckanK1v
	1hh/4PxHM5Vk+I/b0ECeKpIPJZf1rWtR3587inOCSZWksdnZj5JMx46bvIVGmllYX1JbVfNZX9K
	owo+YBbc=
X-Gm-Gg: AZFdTZfQnxD1syLl9c+kTIcXoYlJxiusq4tTLVyRe3uh0Llo1SofKzNE+xE6qysnUg0
	miKnlKYW98irsCfmt0sFvY0M+Bc4Nl9RuIKSDZIsoGojIubzDm1ppvLp72/iVdr0kWQl0wHNis6
	3Miapts6BHDqYN4MloYVuZUlhKzRJV0S2fVeUUPDy5j0zolVZBY13p64qzJye2ta1AYFqFs2Hfi
	/C3HOGlR2XL/FoBvUO1ZjnYWzvgahgdbuqzP8FmkQxekT4gCxSJQg6c3/YiAgkwhXLb1MkcK6H5
	5/tTWASoi+P9WrvCLefxbFSVtzb8lwWpkt1sQ83rLPfHdoqtjTAeJj/sx7v9DlOrYQI0eFZQjD6
	CmhKKlVCZ0jNZto03tQwB8eaOitvhgJoGyLUZIqOr4KJgRqM49GXAJtahnR/K+5/qn+yOZLYZnx
	zmly++/S9xGDW1huHmpFP7qriYLOzLo6YsrER7KgMV8mDlBynRSUMndVcS6CS2Jn5Fpx+4qCS+D
	VT5aD+VHQ/mRS5sHZL2h8Yq+5YWV9SlkhNm7O3U+sK3NO/PxTwbOxbyspy/3IflcMK+lqPIzyGD
	aDF+2HrRnpRitKhjEBE5TM3g15GXpW81fwYvsgPg1rc=
X-Received: by 2002:a17:907:7917:b0:c52:4ce6:5e58 with SMTP id a640c23a62f3a-c55d120a3f6mr113830966b.38.1796977272655;
        Fri, 11 Dec 2026 00:21:12 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781d5sm1167198b3a.28.2026.12.11.00.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:21:11 -0800 (PST)
Message-ID: <01b06e75-6091-49bb-8033-ce5193b4336d@suse.com>
Date: Fri, 11 Dec 2026 18:51:04 +1030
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
Subject: Re: [PATCH v3 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796772463.git.wqu@suse.com>
 <ac77b66a63b26aa60f72ae19f6be463bc5a8c7fb.1796772463.git.wqu@suse.com>
 <axuvXblif-Fyx5-p@infradead.org>
 <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
 <axuxDX4gIIGV7qpI@infradead.org>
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
In-Reply-To: <axuxDX4gIIGV7qpI@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 18:45, Christoph Hellwig 写道:
> On Fri, Dec 11, 2026 at 06:41:42PM +1030, Qu Wenruo wrote:
>>
>>
>> 在 2026/12/11 18:37, Christoph Hellwig 写道:
>>> On Wed, Dec 09, 2026 at 10:01:53AM +1030, Qu Wenruo wrote:
>>>> - Always bounce direct reads for inodes with data csum
>>>>     Unlike the XFS lazy bounce, we can not afford a false alert to
>>>>     persistently increase the error counter.
>>>
>>> So don't increment those counters or print the messages if you know
>>> this is an unbounce read?
>>
>> That includes the buffered read.
> 
> I mean a speculatively unbounce read.  Easy enough to flag.

That can also make the performance unexpected. E.g. the extra retry will 
definitely half the performance randomly.
And this is not that uncommon for running Windows VMs.

We're already paying the tax at write time, I see no strong reason not 
to pay the same tax at read.

Yeah, try to unbounce the read first is not a bad idea, but only less 
than 10% perf drop, I'd call it acceptable.


And this is all done inside btrfs this time. Unless there are some 
planned changes to iomap's read bounce part, I think both iomap and 
btrfs sides can be happy.

Thanks,
Qu
