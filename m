Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361756;
	b=wlyFavK7mUA21/KNN3aCR15MIUQusno0kt9X/LG5TQ//2shkqWMYtZN6RyIIQYIxUoQl
	 +SZ3nnvlxW6FtnBLy7zs+KY7e30qZRrX2z1KB0BI4EBKomtyoNRqA/WFD6QVPSlymXuNN
	 rBZmJGcd4kzQa6553BpVlsZY9z/YP2k1MKi4PAEd9bMc67b8V2vN3eOjt6USIhrrmfK6x
	 bWlyTTLj1PHWWj5N3OggI/ipOUne4Ja64l5eEy6lnqNPQakzXkboU4gHluQx/P7K1Mnk7
	 WvKIRwsSYwZfpmCtVEFkhvRvzREs5Pz6ceSYoMkQy8tpIDKVd6/FkYb1MxUXgpSwYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aMcUxSXxOWiSEFFAEDJmvP57XGojnnWOfBUXSbrvDSI=;
	b=Wlb7U/BIgpYyWV/zib1tHaASWBrp4aMtoS7IzZn0Fdh25jWHlLCPvQPjEp0qgd/Xwq5R
	 eGFLHVCa2Nn6DH8whjQR4jSyZo29xQ0IKLOPE3PsfCSWL4qg9CudbUcRDMiKitEF3UABM
	 zPZ+w5Dn1RvB/PUOzCRJV7PPkI1V8DUAp7rk7E9xNo9nmp6iZZ3Poj5MsAlrGz1Oetg2L
	 /LR4E3Ge615VbEmlstlZybPsC93z3LzDZmdAQxDG5tGp9QPHkD2Px6CGEKVn22li4+9T3
	 fOTi8ldKXOHbvz56X+mYs7RBDpfmNWWArkfaBTyMK/XI/bCJc8+BFW+4L06okLyE6BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="K/+SbHeJ";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A36D606A339
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A36D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=K/+SbHeJ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59fa9b695aso584251266b.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 00:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798361754; x=1798966554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMcUxSXxOWiSEFFAEDJmvP57XGojnnWOfBUXSbrvDSI=;
        b=K/+SbHeJmxSzZ4Fjd9KQ07WYY/yvPg/Ff29Z8/E0uWt4EJNeG1TL/a+tNCqSv2pk6f
         xjl84tUtaRAYvTkOjOrFhjxVx8hYThIKyalicYfr2yQh6/7eIgAIOPxzSfy4jyiXSrNn
         loG+kPg8IF15LOo6Ow+U5R14kz5Lwlyql2ql5noLrGiozAIKz/XpbwWR0qGw0lSjX+Ie
         fAFOaCoIfs6IJh66ZCaJxFnxJ11wP2Bh7m73B1WByU3dERsuqFt6DpHGgfm/H//n2U5e
         mg1aCtX0pez9qmmZ7Aj2DLjQEBXMSoyGrC4xXxpZ0B38Yk5k7UIyHprSvdFbGDJUGDqd
         jfnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361754; x=1798966554;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aMcUxSXxOWiSEFFAEDJmvP57XGojnnWOfBUXSbrvDSI=;
        b=Vom+C835bCcX9f8ivSdebWiuKj9rBGRr5MAhXfcj5hDZo3gqJWdVFmj9GOypVOeC0g
         OxlO7EVKRU7vDx3OO0jdCxlKnG3ScTBsM+O7VNApWGUgPQfwt2SXVScZd5zUqW5DPxee
         SDVZk5kgNSTupMzQYiyqugTUQgpMN8PjyACv9XWh+UeJB5MkQwA4gZqbgEkv4Ey+Pt0e
         Uta4AEmfRuBOiZVSuGPkuR35jtfSNYuScHGeoPCqomONKv5OpExLaL/7/dqxLgeGepJ8
         DtELqE3FN8DYddg5oKB0EiEAmZSL9roU19woI6v0Tjd7yNCV8367gAK968ZzmB+ewGuM
         +G+w==
X-Gm-Message-State: AB4q+uER9vI4speXbDlOnPRK2oAgc0jwYHBWviCSAAdBIG17bRhG8UV7
	dpushVgM2EXsnMPxM9iFSn2oGmC+zF7NbbQinVG6Be9dImId8fhfnwfoKtTYocbnvGSrUgWICeh
	jYDurFYE=
X-Gm-Gg: AZFdTZdzGJhkUr397Ah/2u9ZATYeMqhphxuQSBwnN2zQG/diHrsEEk+xbPqTqG/51KL
	myQZgK1hcHXWe5VNR6KBpBl5y+hs67kis6L2m56oF5FDnwVkRA+5Cpnwmyi63CxtEBB6Q+mvkbU
	irch3TXTRBavRi9C02Zwu0//RJkhsaDPHsV05Uagu1SmwFwGs2w0df+rD5hS0kjeIBja8MPmP4q
	r4vE3IXV3IWf8VGa4NtazuoMCEiJKqvv78WC3qTsSnqAtwldULmprblxki9j54/ZCNXjYPL8AiY
	qr658FqRioRzkwuGYTiLaMIY3n09C1kRKXipKFOFzRqLxWbJdirMmzWk9hD/eJlugogb0QN5VuL
	neLS5WU/0BiZgirYLt/RCnU/wonZTPCiutxyoz7fQKJ3C7DemZn0hmfqhkpDGdK7TDFmvM6sbDF
	zJnxz+CBmeFSx9G9zxmjWhJsH9iSOWR9B7HtLcGaaFpw26vl6eL5RtKbgsnxVx1CzrskyPDsQ2r
	MfpSg9LEuxbUCAxNiqQemFHdruFcUjZ+QE6DvJpDQ2PmRC+OXpSebSXkG0/K9ehXS+Q1wX8ik1z
	CJxlRxk4t6+KvKapcOQFHJkWQpCZqOETBs+UsNfqx6TdYUTX8wosSbZlMpo9pUCT
X-Received: by 2002:a17:907:1611:b0:c56:cc8e:ea51 with SMTP id a640c23a62f3a-c59ea5d8a99mr888077866b.6.1798361754511;
        Sun, 27 Dec 2026 00:55:54 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm17902758b3a.9.2026.12.27.00.55.52
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 00:55:53 -0800 (PST)
Message-ID: <36b84fad-a123-4394-b018-7e91d018c7f1@suse.com>
Date: Sun, 27 Dec 2026 19:25:49 +1030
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
Subject: Re: [PATCH] btrfs: fix qgroup reserved space underflow race
To: linux-btrfs@vger.kernel.org
References: <20261225103929.364881-1-umer.saleem.lke@gmail.com>
 <08eb7dc2-8ab8-4451-8c4a-3903862488c6@gmx.com>
 <2f58ddd48e8639da419b8d7807905d0f@gmail.com>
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
In-Reply-To: <2f58ddd48e8639da419b8d7807905d0f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/27 19:12, Umer Saleem 写道:
> Hi Qu,
> 
> Thanks for pointing me to the Sashiko review. Both points are valid.
> The per-inode mutex fixes the reported accounting race, but it
> serializes parallel DIO/mmap/writeback and blocks the NOWAIT paths.
> 
> I looked at whether the NOWAIT blocking can be fixed without touching
> the lock scheme. A trylock in qgroup_reserve_data() is not enough by
> itself: the buffered NOWAIT path allocates the changeset with
> GFP_KERNEL before the lock when it does not have one (qgroup.c:4325),
> and btrfs_set_record_extent_bits() does a GFP_NOFS extent-state
> allocation while holding it. The -EDQUOT retry also calls
> try_flush_qgroup() (qgroup.c:4374-4388). For the NOCOW direct I/O
> path, data_space_reserved is false for IOMAP_NOWAIT, so skipping
> btrfs_qgroup_free_data() when it is false avoids the lock on the
> normal path, but btrfs_split_ordered_extent() also reaches
> alloc_ordered_extent() from direct-io.c:771 (ordered-data.c:1256) for
> NOCOW partial bios and would need the same skip. The partial buffered
> write teardown still goes through release_space()/shrink_reserved_space()
> into btrfs_free_reserved_data_space() and qgroup_free_reserved_data()
> with the mutex; the cleanup callers are void and discard the qgroup
> return, so returning -EAGAIN would leave the reservation behind.
> 
> Batching the range_changed loop does not help either: a single clear
> call still does a GFP_NOFS extent-state allocation and can reschedule
> (extent-io-tree.c:685,869-872).
> 
> I also looked at removing the mutex and doing the bit and rsv update
> together under the extent tree lock. The tree->lock -> qgroup_lock
> order already exists through btrfs_clear_delalloc_extent() and the
> meta reservation path, and qgroup_reserve()/btrfs_qgroup_free_refroot()
> take qgroup_lock and walk the qgroup ancestors without allocating. But
> the reserve side has a problem: if the hook reserves per state,
> set_extent_bit() can drop tree->lock at search_again()
> (extent-io-tree.c:1390-1396) between states. If qgroup_reserve() then
> returns -EDQUOT halfway through a range and another writer clears
> those bits and reserves the range again, rolling back the states
> already set could then clear the new writer's reservation. Also EXTENT_CLEAR_ALL_BITS includes EXTENT_QGROUP_RESERVED
> (extent-io-tree.c:669-670), and evict_inode_truncate_pages() clears
> all bits with a NULL changeset (inode.c:5575), so a qgroup-only state
> can lose the bit without updating the counter unless that path is
> covered too.
> 
> Do you think the per-inode mutex is still the way to go with the
> NOWAIT paths fixed separately, or would you prefer the larger
> extent-io-tree change to make the bit and rsv updates atomic under
> tree->lock?

I have no particular good idea for either going mutex or going full 
extent-io tree.

But I have an idea that is not yet fully checked: rely on the 
extent_changeset to do the reservation.

So if there is another writer races with the current one, only the 
winner will get the range in the changeset.

I have not dig this too deep, so it's only a direction.

> 
> Thanks,
> Umer

