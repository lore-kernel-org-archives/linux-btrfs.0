Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370862;
	b=D125ftSKVWJZp1rYpN+z8yN47O1wVa+uzohug2xxzzV2Aq21z2H8BxLFP+RKe1INbaIJ
	 0wV/JqH+i4d6eurKQVOsb9Ah3TaehtC4o2o3Aeq8pS+r+BNmSFzojXMQtVKgkeqyiYq35
	 AqH5R/sySfnabl2KvISVTkx/H3RD1eS0yelcM3yAkGNYAUki6gCPcHzQWd0qJBQA6DEXo
	 mu5ojn3tP6WnUNx9UvDAGoYLZQbpVJ0iz/f0ZGfckOCbf08TzBzzMxFePmEU9ozdywLBD
	 t0AZsyAbtKAw7O4zxwcwHTcBCAYu5g+D9kGKDY+OhawD4abylv6c8GaJi2KsCpJ7GEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LmCxjfw6rpWBbBdUG69XeiCLE2rIqKATpwAfbne8SxU=;
	b=Nx+9pPaIOMfzJ5SH5o4C/5ZTw99RepRigcJxLLhdqqs/uFoNjL9RS1WytYiJchiQOPcB
	 lxw8XLQHn01UO8aCRfN9fh06rkjGPaD0sAZzdYXbDydyvo1forl/okUAEYai2cEt2zMus
	 YNlOEG6cB/RaYEln6E5LfbYKQ2TV7c0DApVMT+OanQBKjUb/t2bMKMCJfTHSbwarb5bD8
	 rrZmGFS+YvwgEJrDXlbxVYybUN6U1Einl1fVcJHV3bASt+ysU+F7chhg5TSDsr3oPCLuG
	 Od9ThDR9RsdJCNnOrMFOzB5I+yCV99tSy5roJgG34VJ1Fa9CzTeOMhk2cswcSbfUimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FMyFKgR0;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72384606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 07:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72384606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FMyFKgR0
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50933bdf4bso134246266b.1
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 23:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796370861; x=1796975661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmCxjfw6rpWBbBdUG69XeiCLE2rIqKATpwAfbne8SxU=;
        b=FMyFKgR0bco8HX/I4pOjBvxVYfJTTDrJuH/R4/fNW2cqiFqsi/1fYaNFfmdxuCJyNz
         WHc69tvbOvyMN6Shu5NRIslzy+JlY4lU23pBGrTLbKmjSBFTaHEy5h/QR4QC2hgWMfSH
         NvGqysXJ3LXmOGsaNhfVjFcVfXjQq6xIcumfMH9kVwMXiOytlBU0t6lei/oB+zeymDe0
         ynVSJx5SDOTb8WKK9aVaJrVNn4OXTKP2zbM7MqB47MfCMdUPAStu+Y/choNbdsIAlzbj
         KPvbR1xlgPdWBIefpHkwvAcdSyomxO8C40je42ICh6TE3fTuFQxl0luKjPXXtiti0Bs9
         b9ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370861; x=1796975661;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LmCxjfw6rpWBbBdUG69XeiCLE2rIqKATpwAfbne8SxU=;
        b=nM/EC2sC1jJAEP396RBSLV/3q9ULPoNjlH6Ve4mJKZbxpjl3v77XSrGY2zsXnAoSs/
         +ECzt11NyXCbnkqIUS8QmUcQJKK60DAVB+skcs2ZZx/ar0tqZJ56IneYDnWVgXJjsGbQ
         U1lB/zQ490isIyXhLwXcAiGXN5QAYHGXPOVKWZhKAP6H/3eUtN7FaC005m8IsJl66C7x
         WShJKkjdjAU/veDo+TCchhONw6Sc2VLlXGiVNr7n6t1wkkzGfEHfvKnrqOu1wlIjWtVt
         8bpikbPis2pN6egtKhgr5V2flqNm8IHvnXGBrqLI3KjHBY8tM3UmoegnbLGHL7yFT+Zr
         ipMA==
X-Forwarded-Encrypted: i=1; AL+hErERewJkuYI3jzD1pIz4pLHJBxJUE9hVflmvqYypyiH1lNTlFyqLUI04h2M+IM/r3impddhraEG6eQ6+RA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+IJsoKE+TvTfUyKuqqe1jbDZEvzw7B7B6Azb+/UBXf9Q7JeKui
	a70zPE+hIFfzNwODJuqvmP/4OgrosQb+iwyWhrlJYuM7Bdl9NTcozsxieUAasnZqyHU=
X-Gm-Gg: AZFdTZcBlgCo8NV+i2lcFm0W17BrJYxnYVrqNp5/rBm/M9KTosmcD06I80qApct3OgR
	aOCcU9t3dR2gxTVvHMVGRZWiNPr0SMK159b6H5XgpuR45QQXB3ZhVLvqGTrTH4iKAS7lZ6dYwva
	s9lbpmPEQ8TKXeclfCXFoXuV3xQIE/aDKltDArfy/+KOkxS/C9gJYVAG6RZGHHOkBs9aVp36/oD
	5Eu62N5HmRn5zR/xVI6Vs4gzmPmVN1YaB0/Ziv3Py4GrUlId3nvzCsVtpoEly+VV4+Y2feM09Ou
	Qb2Cw/uUsGWe3oTs8Kn3IofKPte6QdFSTfq5J0CVcvhRQmI9AVmdV4rt9oTQePbNHMkW3PMOsxq
	FT1N+n/InyYiXININHp96y1Yw2nWQA+azY9UMgz/VIL7C6NtO2DzBLyUaZ64eqtlYM8a4lzQ1pP
	d0Jb8GKp2+RsfXy6selZFFzSxLGAgkZDvPyI8zSDGXZ3p4EMxLUqYihL2rpTiC4I0JNegyM+OUe
	WrOT2yNuZf9pcjInrLe2xUG6iJ2JPhGJAimnSRHXJnZafwgroYEcNilxgCaghAUrPbpPFujUdg9
	1QBsbtEddXYKv1sKyBrD
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c5249062439mr350753366b.10.1796370860878;
        Thu, 03 Dec 2026 23:54:20 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm774202a12.26.2026.12.03.23.54.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:54:19 -0800 (PST)
Message-ID: <772f3bd2-24de-443d-b0c0-d79d1fcc2b90@suse.com>
Date: Fri, 4 Dec 2026 18:24:11 +1030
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
Subject: Re: [PATCH v4 1/2] btrfs: don't dereference a missing folio private
 on writeback error
To: listout@listout.xyz, David Sterba <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>, Chris Mason <mason@kernel.org>,
 clm@fb.com, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com,
 peterx@redhat.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <20261203133059.2193197-1-listout@listout.xyz>
 <20261204063235.1033893-1-listout@listout.xyz>
 <20261204063235.1033893-2-listout@listout.xyz>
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
In-Reply-To: <20261204063235.1033893-2-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/4 17:02, listout@listout.xyz 写道:
> From: Brahmajit Das <bdas@suse.de>
> 
> extent_writepage() rejects a dirty folio without folio::private with
> -EUCLEAN, then jumps to the common exit path, which calls
> btrfs_folio_end_lock_bitmap().  For the bs < folio size case, that
> function dereferences the folio private:
> 
>    btrfs_folio_end_lock_bitmap()
>      bfs = folio_get_private(folio);	/* NULL */
>      ...
>      if (atomic_read(&bfs->nr_locked) == 0)	/* NULL dereference */
> 
> so the error path meant to catch such a folio crashes instead.
> 
> No subpage lock can be held on a folio without private, so just set the
> mapping error and unlock the folio directly.
> 
> Note: this was only build tested.
> 
> This patch was written with the help of an AI coding assistant (Claude).

Again, the last 2 paragraphs will be drop at merge time.

> 
> Fixes: 7ca3e84980ef ("btrfs: reject out-of-band dirty folios during writeback")
> Signed-off-by: Brahmajit Das <bdas@suse.de>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/extent_io.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index b2739838c646..9dded5c670de 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -2070,8 +2070,15 @@ static int extent_writepage(struct folio *folio, struct btrfs_bio_ctrl *bio_ctrl
>   	"root %lld ino %llu folio %llu is marked dirty without notifying the fs",
>   			     btrfs_root_id(inode->root),
>   			     btrfs_ino(inode), folio_pos(folio));
> -		ret = -EUCLEAN;
> -		goto done;
> +		/*
> +		 * Don't go through btrfs_folio_end_lock_bitmap(), which
> +		 * dereferences the missing folio private for the
> +		 * bs < folio size case.  No subpage lock can be held on a
> +		 * folio without private, so a plain unlock is enough.
> +		 */
> +		mapping_set_error(folio->mapping, -EUCLEAN);
> +		folio_unlock(folio);
> +		return -EUCLEAN;
>   	}
>   
>   	ret = set_folio_extent_mapped(folio);

