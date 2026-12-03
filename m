Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330598;
	b=0YlZpr88rVeQoQObh//UH6M2qJ4dWeA3WFj4w/LgEN1Lbpgk/mlm5r9bieAB1lwBfQe4
	 cQbT7nYlsKGa93hfArTfhdnSOmeXltgiHkqYVhlXhHkDZHZml1GPjHHyGgv2wth+Woun0
	 HU+3Q+9hrzGmPewexa99E3TKjSmGzdGT8qd39Zx7R7AVJSBJ5MB6QIgkFSf1zB1J963FC
	 y1eVIYwJxm/Hxqofxscjk3pUlKl/LaVjSH+Rtq94RU+6t+1ezV6mozJTaLGK6eU8N7Zob
	 XUCNcuKpf/9ayYyCgbKAt3fCSIj6+/YXM8VjbTaQjPqbszGsVf6pFW24RXlQsy1o1zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
	b=4as9jnrTgiGkhNlh2NkMQm6QkdTh0LHGhOEsVRxW+2sbPus0PUNBSr7sGdJAyTH6g4JR
	 gxrNSaatGf9x0PUumaRAidFea/zfa9hFeiQt/EhKIRxtDAzGtEVMVrL2qHNnYZI1wPN6Q
	 AU+TWAHICXVu1R1KHemFXC7qGhd8koqQilKmh5CrSvTRlGwO7B9ZapZZGXVSKhQkmZIsu
	 RIvJVBKbNOiCPlEdMSU++0N9Yuyixgn49W3/4N0kUP5HrpclHblVK+VIcPvvb0LY2CSaX
	 iCaMpOJaLvAiC7e9vHRlxwEH4BLqqrNoqqlFAewrfqQCZfSoGp4K8cnXR/OPDSlY9rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZMy0zytT;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49863606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 20:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49863606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZMy0zytT
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4aa5833c263so198650f8f.2
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 12:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796330597; x=1796935397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
        b=ZMy0zytTEDghWzOdwlUwWqb30kA71Vguazr1mhoHzUs0p7kxYF3/9iqklIZfwmwwkG
         +qKgWf/pwBAI+e8YlPhhgwXgjrqnTA2rt24Mn5YO0S4+bDVc0B48UtXy1NeytWaGUx7U
         GTySnByVaN5HX+Ugl0wCmetLyqXg0xCoNMdDLoW7MIvoUYpLEslgSjS5FNa1G5DMuqw+
         AOFnqDpXCLJjEVru8Y8y76eKFfcnFkV2LG+KNDdRBHioXB1LiMitJ5gu8NspmLrpXCvf
         QPJLcKsh8M2sSNDNG6qLwWgldCCNOPoE1lWtvcY/QxIKbQ3cY9oYB3jHIQO30IYAmJ0X
         5KaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330597; x=1796935397;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1hrgPCCjpS26tvosP5sOVrjFo6Vg2BVZPm1gUNckp4=;
        b=tZyMA9XrRXLhMqnxQMBpynZ0aDPMQBS6wA3FOq1jpy90ZlGAPgjtQTRzjgKMyaFzYa
         +P4mafzROQDsjch8cjs6+olkQ3jZzMwDIngx0nG/x3tPJ1El1imuZpqBGayNYYFRyEXd
         jN4Ndr0S2UtPusou9dv2iieKjuH3+tt/cruxJwb6raI4RIOQsTtwBZ4ZRdFPZa/NSCZJ
         +jj2IoWJ7wGK75i5L+EWAY1fy8UfpNMCvyPq7kfTTOwzot7a8MegTVuYh8HCLJhZ5wn+
         BBNKWqCOVc1EWVoW9xF9on7pQjGorQu7UmAC4BX1wU0u6kOw6i2S0jO0K+ndWI2wM/W0
         JhOQ==
X-Forwarded-Encrypted: i=1; AL+hErE/J2WP5dmYqkhcrIrXixi0lpYRR71itoaHt/LNdGXWp8aA4ABbrJdTp5Cl7KGIMAsz1LtBPs3FceXiWQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8bxMMCLWUMPWUj6CuuerernqOPSPXke7Hq0XB59S4Jcu1MWHvm
	k8gWKdGmEMHm0GdJRtSAV7DlFhqYk4/47KzZT5oHdfyUwI75EFHS7ebuwuO620Vph+0=
X-Gm-Gg: AZFdTZdI6laRgZ4hpsNJj/vsGEtuohzykBCcjpv2do61LdEV3zgdA14D7T6sfhbp+hS
	RtfBijocqzTflxWGtrRGO4MfhDQ2nRzaE0wlIZTq5AoEevPBm3dPJqhk0jruBcGrS6Oz5fUNViJ
	9azcdEbXJKF8hnCFwPDu+Qgf4MH3AhMH4cGXHM3/uXw+JHfvJV/pDWQGzeXPpt7eZ8gWSylQ79P
	p8TGi+844xHwXg7V/mIxSZ5IlOAJD5LeqIMLMrLF29nMoZaC2zvRzyXAd89YvqcngElv5gXJeCE
	+G3llox16ZXl7E+LbuDibcmyltsxGJp26swjD8oCQqEvrBhSqabsQuLmxraG8Awu/MS61uZQGu3
	T3/+UFMMw3eCergh6qxPQeNPnvH2cCmo5z1zMhAlDH+NwdkjiiNw+m/0w/mC3Zu26L7uLOrlVrU
	/S2YMUw/UiaczuiZxEGQy/9kNUPTdf9KudZbLZaj3329hGjnKsOgNYHxdEBbsiOcvOppM6EMpDY
	a0jFqOo5lgw50CELulyHRUzjcIYZiI2fW+XpAeNv9JSdJaaXOLfigZJ2cizEEanfuJ3hCit29fI
	fY/wK0vA2XbLisyDtLXi
X-Received: by 2002:a05:600c:8719:b0:4bb:e402:33ae with SMTP id 5b1f17b1804b1-4bbe40234eamr55215695e9.16.1796330596720;
        Thu, 03 Dec 2026 12:43:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm315465ad.13.2026.12.03.12.43.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 12:43:15 -0800 (PST)
Message-ID: <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
Date: Fri, 4 Dec 2026 07:13:08 +1030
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
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
To: Pedro Falcato <pfalcato@suse.de>, Brahmajit Das <listout@listout.xyz>
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, clm@fb.com,
 mason@kernel.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com,
 peterx@redhat.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com, Brahmajit Das <bdas@suse.de>,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
References: <20261202041853.4184717-1-listout@listout.xyz>
 <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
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
In-Reply-To: <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/3 23:58, Pedro Falcato 写道:
[...]
>> When the read completes, the folio is re-dirtied without notifying the
>> fs:
>>
>>    bio_release_pages()
>>      folio_mark_dirty()
>>        btrfs_data_dirty_folio()
>>          filemap_dirty_folio()
> 
> FWIW, this sounds like a variant of
> https://lore.kernel.org/linux-mm/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/.
> (which I will respin soon)

One assumption doesn't meet the current code.

 >  - ->dirty_folio() relies on buffers/IFS/etc being attached to the
 >   folios. It _cannot_ attach them itself, as dirty_folio() cannot
 >   block.

Iomap is already attaching it:

iomap_dirty_folio()
   ifs_alloc(inode, folio, 0);
     gfp = GFP_NOFS | __GFP_NOFAIL;
     ifs = kzalloc_flex(..., gfp);

Either it's already a bug, or we won't hit such folio without private 
for the non-sleeping routes.

> 
>>
>> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
>> touch any btrfs state, and the next writeback calls folio_invalidate()
>> on a folio without private, triggering the above ASSERT() in the
> 
> ? why is writeback calling folio_invalidate()?

If a folio is beyond EOF, we have no need to write it, thus can go 
invalidating it directly.

Or is there any better solution from the perspective of MM?

Thanks,
Qu

> 
>> bs < folio size case.  If the folio straddles EOF,
>> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
>> instead.
>>
>> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
>> if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
> 
> NAK to this approach. I need to think about folio_invalidate() and its
> interaction with GUP a little harder.
> 

