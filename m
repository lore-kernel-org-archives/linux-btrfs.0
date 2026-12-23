Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060246;
	b=LoCmIErOIbmRbELmi5J4A6Nz4PaJCn7IIQzJlI4ShYZV63eACYeL4OASUIDKiPgKtEr2
	 wb0rUXw60hK0NE1dN2j1oKslGalJ/KIDIfvsP8qpX+B/WOnPc/hoBmwMIDnMejwvVzjjn
	 Kjqsh94Sw8l9F28g/8VJJ3dfWqde7unQXku0Afansjn4FfuhDiteAn1lw3tCHNbDi3AQu
	 1VnvW9HVQgH/TJTR6Sp3tEh7kfnYcbHSFPDXg9vLAHzAsXhppx3ZBXqhyNLVpFB8wsAS1
	 wubXlaqUA3ToKkyWoXGg4VnCJCHtZNfj7n/s87jQIfUMjhR15L0wkwvCHZobNDnloMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FhvO+xJUd1TWnf68Q8HjO3rsG8HXVvPyBD7yOefYTQw=;
	b=PD2dl8ydN7WxDteZHuapin9fsROP2VJgbOgOeRVj8g8H/4ceql0HtQQYEGKf9Gv2Gn8j
	 nmZ78yig7hepPeVSyGSHfFzJaBFCTvSZ115csvbUZBERtn4VieLpwd+khMgS7Of9K+rZO
	 UGKjkikDw2kC4UNkKim1R0Ce85N787FWbES+O0GypB1sVmGMhLzGCjJvDDyHKeYRnTgKF
	 3B+whSjTuE/7rTq/VkWTaJ0L8nyiCkuZsdUTASWJrFw9Dqv9IiAjHmtrQGY6C9xTb50sF
	 FUy9EOROBjh6TcZEgMs3IUFFSyeNs2jTO0m+ZxOaHNRM3x3OsuQeYB1qvHYS3Nkshig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UWPTiPKv;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3B2606A337
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 21:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3B2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UWPTiPKv
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so21170665e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 13:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798060244; x=1798665044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhvO+xJUd1TWnf68Q8HjO3rsG8HXVvPyBD7yOefYTQw=;
        b=UWPTiPKvtHTjQs0E4fCuGmnglAKA8Ki8m8KelI3PE7xvGFd+WWFfQzC2mGS26mklRu
         Arq97knhpwe2u9uAKeu++cya0VzDq16bOFhnECvSn1Ph0qQYNJQe+I2VDE8gRVa2j4/+
         IMrrkACqWXATKw61+vERCFbC9+N/X1XAUQGdZuU3yK+3pULPE/3hrOEWl9zcx0OFUPia
         1w8l66m1IIuwi2ZYmyoZ7eY5WA994ye3+lqWpUJM+95GrwNT9fcs307Ia2E9PIl4tys3
         /kI4t6MrlFcodaSOXIG7/Sau9UbtD6WHPZJL8YffZcx3xH9dPutKPa64r2kNrB4qfk8K
         iN6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060244; x=1798665044;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhvO+xJUd1TWnf68Q8HjO3rsG8HXVvPyBD7yOefYTQw=;
        b=a8C9+wQTjoJHTWbdBcCqtzG01Xl7R+tffYS2KbYlVGOGhgxqH7VG7MrIXDhDyQkUN7
         0Q2YqZBL1egjFjdM1AGirgJJceYEhKiceZuaksozEGgZH5AjAwpddtLp1+CWA8NclPvD
         2Y+Rbf9kwRr4Thwm8u3xrIi1wjONdo2e66VFGslmQnsWn9Hb++Sj5TJxCrvJq6Mk8SZy
         9Y9YG+aHGuF4XJxdIW121JQDD8ixZ5pROaK9V0R5lqsf+PnR+ON3WQkj082dw+RHR+Ck
         u6DnuJmOQdLSt6wVyWl/objHkp+r4Bikme7J0BYdgjxEe+buBepGhEClsVFVngaSeyCV
         nNAg==
X-Gm-Message-State: AB4q+uEORMlrn2eNjWLohlkQPvLBHcdZ2LENRSY57KhNPpFDiqGcJ3Tr
	GmkvBKU0gqau1yVEPYD2lzKvwr0A5dAFM6XBczpaJqVGmp+mziS5enYc8vw4PVsushw=
X-Gm-Gg: AZFdTZeTXhdaqwFNxaWmM/lI2FV27auNmoAQH0Q7NF2WVKta1C94PqICmL5ucMvC/gx
	nfpVH0/O10XO1+eTOI8o+wAK4S58QmPt22cBzBsmE8GD4EuPdcyzuQupJ5hkutIkb7EoFRPgcfO
	mLQkBfAdwVifPgM+mgJrrrk8655FlKFMksZLBpMwG/8GFDnvzvfFBeUWGXIeMYr4/iGdqXpqCnd
	mZRhabAe3C09gLwbq9fFuH0kH/pcxojt6xH2rIqh9ZmFvbI5NmCHo2onDOKgWqA28jngJmbPza4
	BIH7FoWfBCL8Dk3/v+3nnGkfTa7ZlDe/zPnHpjU3LRXZulesgz4O26NZ0NjwnWhw4vxAtzV071U
	+0fcztM2xFv+S9aZ5iU9emw4XxLQX/IdNjummJJtp2rSPKqlQjwOahRKqQvGaV6Ec2B8dGXoJNi
	49+GGnckYn/qokzDz1y+Dd1eVGSAmGl2Tk37gLdJaM1OczsWxlo5RiJTlgK0jAfXdyyDozuLY4O
	tQb1H/jn5g7tHh4HoVRHzreqHeK6uTQYHDNXPdqaEO2/0shhUkLO0TxcWovO7Z9UW2ckybEAMVj
	QruZ26JKFoePRHTRc34Ya6u4Rn+OrPVhYl0ghMz1uzk=
X-Received: by 2002:a05:600c:3501:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bdccf635a4mr163899265e9.15.1798060244074;
        Wed, 23 Dec 2026 13:10:44 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm25419215ad.5.2026.12.23.13.10.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 13:10:43 -0800 (PST)
Message-ID: <db283fca-670d-427c-9829-ff4b2b37a18c@suse.com>
Date: Thu, 24 Dec 2026 07:40:37 +1030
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
Subject: Re: [PATCH v2 3/3] btrfs: raid56: rebuild reads from a missing device
 in one go
To: Christoph Berliner <caberliner@gmail.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
References: <24e8761c-83e6-4f28-bf06-795b6685508f@suse.com>
 <20261223205524.1634193-1-caberliner@gmail.com>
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
In-Reply-To: <20261223205524.1634193-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/24 07:25, Christoph Berliner 写道:
> On Thu, 24 Dec 2026 07:19:44 +1030, Qu Wenruo wrote:
>> Both results 128K reads. So does this really saves anything?
>>
>> IIRC, with the 2nd patch, we can just skip this one.
>>
>> Just as Sashiko pointed out, overriding the mirror num can screw up the
>> read-repair retry, by trying the failed mirror again.
> 
> Thanks for the review of patch 2.
> 
> You are right, patch 3 does not save any data after patch 2. It saves
> I/Os: 2 reads of 64K instead of 32 reads of 4K. On old hard disks this
> makes a big difference (512M in large files, first of 3 devices missing,
> raid5):
> 
>               patch 1+2   patch 1-3
>    read            683M        683M
>    I/Os           90206        7450
>    time            408s         59s
> 
> With small files it is only 14s to 11s.

OK, so it's saving IOPS/read requests, as we do not merge recovery reads.

> 
> About the mirror number: yes, if the rebuild fails, mirror 2 is tried
> again for each block that is still bad. This is on purpose. A single
> unreadable sector can fail the rebuild of the whole range, and the retry
> block by block still gets the good blocks. The cost is one more rebuild
> for blocks which are really bad.

Instead can we return the proper mirror number instead of returning the 
incorrect mirror number 1?

As for mirror based profiles, we return the real mirror number, thus 
it's better to follow it.

That should also resolve the sashiko's complaint.

> 
> If you think it is worth it, I can add the numbers and this explanation
> to the commit message.

Yes, please update the commit message a little to show it's saving 
IOPS/read requests.

> Otherwise patch 1 and 2 work without it.

