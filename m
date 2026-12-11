Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022056;
	b=jYwq6Vgc028/9kOcL5ZXI5JcwKViic3rzlfudozizhozefVBjPYz0fSpmK+8BnnBzavB
	 xUVlwV/ZIW70yor8DvxqAZYA5HCMcpsJNjZ4pj8WUZcaBdN5lBC9ScWum++BnPLrV6XCu
	 eJOGWPMbGH0MImap7yWdyEZbTXPNO2AGMXdh2/L1Vweo0AvG8lIg6inejryzecwzZvo7r
	 pVkJGPs2/3tRtWhyZ9S/wylNNbCvoMfvh0IxB568oexC/Wu+WApR6NNxZMge/YcCHiqTg
	 RYa5rK9vpVwi1imkvT++fvITj0dMUNi+X9YnOqjnCwJpFvwU2GldH+qxSRhQss/YU0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tvNXSpowWt74VdwPHaH4ZiIiPXbX1G4IMuYwI05E+as=;
	b=j1Fu4XJstcRXXHJo/sVgOWoq+Dn6q9vT6C3Y3INo+zNA1kJmkORfXG3gBeyMGnIzUrJl
	 6eO5Tx44VxknlKE7YDaASS9agR/yRbCOj4k8bpOstGlFPSEuW0LcyOOqq2IbtXCeF8YWQ
	 TAAYIjemlfhGjsAmhHsLSZU247fhOaxp98Z1IbQoaktPhv4o9tbZYiWcjfTBNN/lo1TWx
	 ELgIhAHwC76mGJZUSmtOf35eA3MHm64tHcbPcRSnMbjsimQGn3geNdjCpAybU/OAQjS+A
	 s08recsjbTUlRRy3Wa6W4M5cLsFqKw+CGX6FF2XECkUQBXtspVTi5XV/6fonKFkH16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TcoDjsUs;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83064606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 20:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83064606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TcoDjsUs
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso63807466b.2
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 12:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797022054; x=1797626854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvNXSpowWt74VdwPHaH4ZiIiPXbX1G4IMuYwI05E+as=;
        b=TcoDjsUs4FeZDbutVX3+ePuIKAs9HTOsay5VEl/nLhEulETAXmWZ3C6XpRUj3fQMmT
         22BShhWID0IhGdxTWx8HYvN38T8rSH6DCnStvrAlLqWu8iwKd9TCvkdoU+7z+dM7H1XU
         +yQH97iBxq6Jc8XtiFEwBs96XsI8pORTmTSFmE+cigCddUgN//OkJPr7IBTxJo7rxpPR
         ZZ3qnqRLEn6T7LmLjTdpfVllmHtnZuypWF7/uEjSzc0Yc6ZJjs+H0KnKFRrYPxmzER34
         dEDbhIoE5amLMbnhRoRyG7rmYYPfPqkiB9+xXpU8epmIPmTgoyFOVDuWurLrtZKPrzob
         OdKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022054; x=1797626854;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tvNXSpowWt74VdwPHaH4ZiIiPXbX1G4IMuYwI05E+as=;
        b=fAccjHtd4FTgXbTrDgv6d1mpH2tOubK6kzzVkH9mUjv5MzPCosVeSVk7mR4cc32+n+
         8lYoamFE3B+0tnq6DOQOhfxA8XvjOTKa+VwJu7Ey4OtCknNRN7kgfOwHRGw5h/My7J01
         1S2N0Uuv273lU+sbTbsFcVoaZDsXvxz5GBtKgPrrGmB+d4ndFDY35Gv3DUwlVN1OZRKH
         b0XsjrT/Vo2iXAWtNJF2eQClqwvJOCg5R9KqW1B+kkGwD5etgYWAE5X690wZfA8cvn4y
         qv1VLgX4hejBURF0Ed8ZtrAuBRrnzDoO1/Wf+1lvU+8D/lrm76+o87wjQfzhZsv7AW11
         fGMw==
X-Gm-Message-State: AB4q+uEIRJlOxZLUvT0Qp8ZxGCxP2eqN2dyxq6ESRCmF4IHCXLJEv2ZJ
	q9J36pWLPNf9peE3j+huY4Nrzsa7JbmEv/G8IPhvXR9aHhH0NovVQsxbPF60DPmVYD3GtIBud9t
	rz9TDTsY=
X-Gm-Gg: AZFdTZemwM9E5507DT12lQeqeO2jl5cahS7IH3ROdoN9BLMx9QLTWNpuSTCyjWz7lPH
	Xa+f6UbC/bQVfPimmvPfINHOeobSdAfy+oxqCVZ3GRTEvDlCItltnjZq/6lhK0JwFqUY9bAVrx3
	YvDQv8PIbmEdq3gOfX1aKji2jt0JCtctu4wVU0rQGDDnxO4q5WBNfIvRmr9SD/e8T0ZWp8XeTiP
	lyoqirhpImqMEBjjgZAw1Ff+l+y0h6z8rUDLK12fs84zxqUfzwoyk+P/xt4Jx6DwiIByZeBprPz
	Vhhk40Xm8yP44mXgaRMoucpjsZs4rOBBSloRssgJbqgQwq1n6aV+7QaIF0WKipD3yF9iv3HXAr8
	Zd9oir5Y3hRIa1zC87RQfw9WCv+MPqYl+fyX57dXWOvBx2meJapKPCGRaKN/A8u9b7AuO3gbqR6
	g8iR/PGo3pqWpFcgZGN0IwR+oNxB8pVlT40xLC+J582fSPk2w2/5iQbOEH6+PEbb8e4mw/hyS/e
	pBsQsx6IC/emH7SGeIPrPlEZZbbzI7UIafJ70JjUF+JqV6RYvLRVP+wSI9wLLDv/np0V4Gw41Si
	MdClAlZIKdYqRAnN3yvBjxs=
X-Received: by 2002:a17:906:9f90:b0:c52:51aa:46bf with SMTP id a640c23a62f3a-c55d119a3cbmr321607066b.36.1797022053720;
        Fri, 11 Dec 2026 12:47:33 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm3814837a91.2.2026.12.11.12.47.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:47:32 -0800 (PST)
Message-ID: <0ae9c946-7f99-4fc2-9334-da584f2ca41f@suse.com>
Date: Sat, 12 Dec 2026 07:17:27 +1030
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
Subject: Re: [PATCH] btrfs: end the repair when a repair read fails at
 submission
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba <dsterba@suse.com>
Cc: linux-btrfs@vger.kernel.org, Chris Mason <mason@kernel.org>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Josef Bacik <josef@toxicpanda.com>
References: <20261211183802.1112404-1-torsteine+linux@gmail.com>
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
In-Reply-To: <20261211183802.1112404-1-torsteine+linux@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/12 05:08, Torstein Eide 写道:
> generic/475 oopses in the first iteration with DUP data and metadata.
> 
> ### Reproduce
> 
>    MKFS_OPTIONS="-d dup -m dup" ./check generic/475
> 
> 1. dm-error fails all I/O, so a data read fails.
> 2. The csum lookup of its repair read needs a csum tree block.
> 3. That csum tree read fails too.
> 4. The kernel oopses at address 0.
> 
> ### Cause
> 
> A repair read has no end_io. Its completion goes through
> btrfs_check_read_bio() to btrfs_end_repair_bio().
> 
> But btrfs_submit_chunk() can fail before it sends the read. It then
> ends the bio with btrfs_bio_end_io(), which calls the NULL end_io:
> 
>   btrfs_check_read_bio()
>   | A read failed its csum or I/O.
>   |
>   \-repair_one_sector()
>     |
>     \-btrfs_submit_bbio()
>       | Repair read of the next mirror.
>       |
>       \-btrfs_submit_chunk()
>         |
>         |-btrfs_lookup_bio_sums()
>         | Returns -EIO, the csum tree read failed.
>         |
>         \-btrfs_bio_end_io()
>           |
>           \-bbio->end_io()
>             NULL, oops at address 0.

What about just give it an no-op endio instead?

> 
> ### Fix
> 
> End the repair as failed instead, so the original read gets the error.
> 
> Do not try the next mirror. Its csum lookup reads the same tree.
> 
> ### Related
> 
> A related patch fixes a different bug:
> 
>    "btrfs: fix bytes_may_use underflow after a failed tree block allocation"
> 
> Link: https://lore.kernel.org/all/20261118170332.992625-1-vlad.wing@gmail.com/

What's the point of mentioning a completely different bug?

> 
> Fixes: 7609afac6775 ("btrfs: handle checksum validation and repair at the storage layer")
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
>   fs/btrfs/bio.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
> index 2e12a6d7e16f..40f27db13843 100644
> --- a/fs/btrfs/bio.c
> +++ b/fs/btrfs/bio.c
> @@ -102,12 +102,23 @@ static struct btrfs_bio *btrfs_split_bio(struct btrfs_fs_info *fs_info,
>   	return bbio;
>   }
>   
> +static void btrfs_repair_done(struct btrfs_failed_bio *fbio);
> +
>   void btrfs_bio_end_io(struct btrfs_bio *bbio, blk_status_t status)
>   {
>   	/* Make sure we're already in task context. */
>   	ASSERT(in_task());
>   
>   	bbio->bio.bi_status = status;
> +
> +	if (bbio->bio.bi_pool == &btrfs_repair_bioset) {
> +		struct btrfs_failed_bio *fbio = bbio->private;
> +
> +		fbio->bbio->bio.bi_status = status;
> +		btrfs_repair_done(fbio);
> +		bio_put(&bbio->bio);
> +		return;
> +	}
>   	if (bbio->bio.bi_pool == &btrfs_clone_bioset) {
>   		struct btrfs_bio *orig_bbio = bbio->private;
>   

