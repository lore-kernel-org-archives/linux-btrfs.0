Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706853;
	b=oee0J40SYAybIn+F3c85q0Ar2lRxI4wQD9iMahHD+RR6Ux0OEswoUtQwKUE1kTRBpMaW
	 YmKiLnw4qq8GUgJxBPrczjj/ey+1mp7FIriHJnDX30JDnQevDcjhPEfAk7ld2CApDHDdG
	 nU/L2p18ykcQ9A9E96Zh/Mh+ORpLg10by16vI67QqQig8MQLRBc9rAZvEtvNbPgAizZlQ
	 dKK7RwPOj9YfKbfZxBsipPeq4ov6tIYs9YOVRSwt9sxxS5/v6CUmBv+72RW+gvwimd2fX
	 /he9gGY5Jk7wpdJEA9yRiZDSxZ3kNAtYYeMhD9Rno8GK6LzHLn/QvWIYWKMMsZanKyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e1DUJKb4s8pntqyASyi0HZ+jNaXaCtAZPcd5879Y20Y=;
	b=jBeeiqTnkXyWe/VO94K/fwfpXNho1xBWBP+rf+Y/2QJW6uf3dogcpLDVsovrlfaa/XLP
	 QiJUDcjOEg2IYN7Tu4Ewug67ihOquDtoJV5KxvZ9WnPomQJKSPEApWA2ZX5nTlfkQ4hRe
	 iEl+n3OlcTJnC+VOBShlqOj3h5iT7r5QDMSbjJbLncR00klxSFULFfMfZFSUvKiAvo+Zz
	 nSNQEuuaNhjEA1X2I1Fq+b/d2+ED4CMuGE8CkV5V9a5I4X/wpFUjQOmKRXIObVt52LOHU
	 wQveqlebasf/YvhzPQO86fGzhpnmesjrdwY070ALyjSGHroSMBYyEgEZmasUk0qrzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fUHmVaRw;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FF5606A33E
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 05:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FF5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fUHmVaRw
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a192844so558547266b.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 21:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796706850; x=1797311650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1DUJKb4s8pntqyASyi0HZ+jNaXaCtAZPcd5879Y20Y=;
        b=fUHmVaRwGvdxoZioAFMxAH+dLCq5jqQg4oIKYHvww/pilrZhT7olGB6VXuIQQJlP/1
         G1y4D5iRxwjwXMPuRss3H0QYgHVgbUF+rw+Pjwc0mQo0Eg1A86eO7SAsfmd9ScDlslut
         m0Euf44TBPoDvtuWYdI8HYCju3Ob6zSHHldFXbaR2KpjyhP3ZWDHrGV0cosXh43Mr8IL
         gU0FKxokp9/pxFRQPWsjrmAiujn778pxI6ujIynomycqpxNAhq3uoEof0jcZnoF/kZJo
         ZXZ6pIsCtJqajgen0oTvb5at9h48TZqyEvYbdPrBeadmy33OVAYT78L/DoKzYbO2GJUu
         Kamg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706850; x=1797311650;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1DUJKb4s8pntqyASyi0HZ+jNaXaCtAZPcd5879Y20Y=;
        b=AlIiRrSNDgNE0kwkQ1fb+Dg8PngkmeGvLVm0whg1nbBy2c2KXMUoT9KIwP3+CkzFkJ
         l6uw1Bqh294vDkA73yJHptpuoth3wWsW9sJm1zPENvnqnUosF/PZ7iUGyrspKQhU3Yz7
         C2/9Sf8T0E/HGBJA50QpsZN5MM2vHP9FDzC2Rb8E0sgyvN45SncT7gT/aIPqh4oTooNN
         EoFNn5rM2/0UEb1vsGvcMbY1Ia9yibUJWpCijFjjQJuFr16l5hLecGGzI2LhL3Z0v373
         GoNdvDK931ufavNbNU+C/XBCzwqtFIHa4RJRr6EJP481pfI0RG3YUktOIc5s2SLlkX5a
         Kl0A==
X-Forwarded-Encrypted: i=1; AL+hErFMYDfmwVplk7uL92TcHIFP6EfhyCHLuk6o4d/jqtR/To4PbGox30NyfecgvnyEMnN+zsZqll/8vgiNPA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+dUT/LXHHSy7N/L1MlYqfTPIxgrqETE4ZtbG5GoKWBoi3FChMD
	/7sM7sb/8fkm084/oVsn4k9sxtNumjsLUvHd9CMIYQDzf9t0BHLEx714HnHfZ4tiDc0=
X-Gm-Gg: AZFdTZeDxCBdtggh4MmEc0DIg4gvjXu0QNhOTbSa9M2wx6vjdwlwtXFYCmlswBfSzbI
	HQ+nNUseWtbXnofQ1c07vIw08dF6pERDUdW+oufMCYVhGH9ftQNY2fDsJ+u/DmusqHfj3AltRai
	ruEFVGe+k8iWeViysCw77BDAU5F9BMKHgZzBglLHs1dmLjCEoXor3b7E6CkS8D4AR/sO9hMuQiq
	9qJhwOZRWJxdJuyGaoZSkIXHc3d0gG1mu8D40kVgdzfNp/WVOLGdwwEizwiCELLL0KYGH5skjVI
	v5yPvlcZuXUSNUTuEJfr9VUoQ2CUrmpRccN0Y07oql8A1Hkplf9CgffJF9qoUDwu8kJkVeIpHtf
	wgaxk+fKO3cPG5/htnengYVue5Nfz2WS/oo6Cd4mQlA5rPOfZlRtErkBVBYOi0hKgyS6fFWGOiM
	78HoEgwh4Cfx38mTtWGdOZ8MuojtxGENLfrhHQTGcbRGQWWs10yfjlOb0uU7hg3jnCnJ0Y4sAf7
	lKob+7jUOI/0JEEeWk/Zb55iCwo0wI9fPrL7bfs48Uu/1kQf9O2Fne+NH+mMRczXE1JCuvyA1HT
	u3j5BPGIjiR7SKw2zlnr
X-Received: by 2002:a17:907:96a9:b0:c52:4c65:589e with SMTP id a640c23a62f3a-c52625a9695mr817513366b.47.1796706849863;
        Mon, 07 Dec 2026 21:14:09 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda893fsm2232455a91.7.2026.12.07.21.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:14:08 -0800 (PST)
Message-ID: <c90320a4-8427-423d-a0f8-f9bb28df6122@suse.com>
Date: Tue, 8 Dec 2026 15:44:02 +1030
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
Subject: Re: [PATCH v4] btrfs: do not split COW direct writes at old extent
 boundaries
To: ernest.borowski.git@proton.me, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Filipe Manana <fdmanana@suse.com>, stable@vger.kernel.org
References: <20261208-btrfs-cow-dio-extent-split-v4-1-8da2b58f78dd@proton.me>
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
In-Reply-To: <20261208-btrfs-cow-dio-extent-split-v4-1-8da2b58f78dd@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/8 11:57, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> btrfs_dio_iomap_begin() caps every mapping at the end of the extent map
> that contains its start. Reads and NOCOW writes need this, but COW
> writes allocate a new extent for the whole mapped length. A sequential
> direct IO rewrite of a fragmented file therefore allocates one small
> extent per old extent, and pays for an extent reservation, an ordered
> extent and a bio each time.
> 
> Commit f85781fb505e ("btrfs: switch to iomap for direct IO") introduced
> this limit. Checksummed files avoided it from 6.15 to 7.2 through
> commit 968f19c5b1b7 ("btrfs: always fallback to buffered write if the
> inode requires checksum"), and hit it again in 7.3 through
> commit e9b7b9d9e78e ("btrfs: use IOMAP_DIO_BOUNCE flag instead of
> falling back to buffered IO").
> 
> Allow COW writes to extend their mapping across the following extent
> maps, stopping at preallocated, compressed or inline extents and at
> fs_info->max_extent_size. After a short allocation, cap the later
> mappings of the same write at that length, so fragmented free space
> does not cause repeated extent map lookups and failed allocations. Keep
> the single-extent limit for reads, NOCOW writes, and writes without a
> data space reservation (NOWAIT or no space left).
> 
> Rewriting a 256 MiB file fragmented into 65536 extents with 1 MiB
> direct writes allocates 256 data extents instead of 65536, and leaves
> 256 file extent items instead of 65536.
> 
> Fixes: f85781fb505e ("btrfs: switch to iomap for direct IO")
> Cc: stable@vger.kernel.org # 7.3+
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> ---
> v3 put two nbytes over-count fixes before this patch.  They fix
> unrelated bugs, so v4 sends them as separate submissions.
> 
> btrfs/366 in the fstests series sent after this patch tests it.  The
> test fails without the patch at 16 KiB and 64 KiB node sizes and
> passes with it.
> 
> A COW direct write still stops at a compressed extent and falls back to
> buffered IO. A direct write overwrites whole blocks without reading the
> old data, so it could extend past compressed extents. Is that worth a
> follow-up?
> ---
> Changes in v4:
> - Sent on its own, without the nbytes fixes of v3.
> - On a zoned filesystem, do not cap the later mappings of a write after
>    a short allocation: the allocation may only have filled the rest of
>    the active zone.
> - Commit message: re-measured file extent item counts.  The v3 counts
>    also included key pointers in internal nodes.
> - Rebased onto for-next c1cd84c09d57.
> - Link to v3: https://patch.msgid.link/20261206-btrfs-cow-dio-extent-split-v3-3-cb9e447989c9@proton.me
> 
> Changes in v3:
> - Cap a COW mapping at fs_info->max_extent_size.
> - After a short allocation, cap the later mappings of the same write at
>    that length (a 128 MiB rewrite into 4 KiB free space holes: 35318
>    extent map lookups, against 294169 in v2 and 32768 unpatched).
> - cond_resched() in the extent map walk.
> - Extent counts instead of throughput in the commit message.
> - Link to v2: https://patch.msgid.link/20261205-btrfs-cow-dio-extent-split-v2-1-03c41b39af5b@proton.me
> 
> Changes in v2:
> - Fixes: points to f85781fb505e instead of e9b7b9d9e78e (Qu).
> - Shorter commit message; no code change.
> - Cc: stable stays at 7.3+ (the patch uses extent map helpers renamed
>    in 6.16).
> - Rebased onto for-next 14c2fa7e3d.
> - Link to v1: https://patch.msgid.link/20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me
> ---
>   fs/btrfs/direct-io.c | 89 ++++++++++++++++++++++++++++++++++++++++++++++++++--
>   1 file changed, 87 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
> index ca0311e352a..278ba0d1ac6 100644
> --- a/fs/btrfs/direct-io.c
> +++ b/fs/btrfs/direct-io.c
> @@ -22,6 +22,12 @@ struct btrfs_dio_data {
>   	bool data_space_reserved;
>   	bool nocow_done;
>   	bool updated_isize;
> +	/*
> +	 * Length of the last COW allocation of this write that came back
> +	 * shorter than its mapping, 0 if none did or the filesystem is zoned. It survives the reset of
> +	 * the other fields for each mapping, see btrfs_dio_cow_write_len().
> +	 */
> +	u64 cow_len_limit;

I think the capping-at-previous-allocation behavior is not particularly 
helpful.

Yes, if free space is fragmented this can help a little, but we never do 
similar capping for buffered writes.

And it's also possible that between the two allocation, there are some 
free space added back.

>   };
>   
>   struct btrfs_dio_private {
> @@ -339,9 +345,17 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
>   		}
>   		*map = em;
>   		len = min(len, em->len - (start - em->start));
> -		if (len < prev_len)
> +		if (len < prev_len) {
>   			btrfs_delalloc_release_metadata(BTRFS_I(inode),
>   							prev_len - len, true);
> +			/*
> +			 * On a zoned filesystem an allocation also comes back
> +			 * short when it fills the rest of the active zone,
> +			 * which says nothing about free space fragmentation.
> +			 */
> +			if (!btrfs_is_zoned(fs_info))
> +				dio_data->cow_len_limit = len;
> +		}
>   	}
>   
>   	/*
> @@ -371,6 +385,61 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
>   	return ret;
>   }
>   
> +/*
> + * Return how much of the range [@start, @start + @len) a COW direct write can
> + * map in one go, given the extent map @em that contains @start.
> + *
> + * A COW write allocates a new extent for the whole mapping, so it does not
> + * have to end where the extent map at @start ends. Ending there makes the new
> + * extents copy the boundaries of the old ones: a sequential rewrite of a file
> + * that was fragmented by small random writes allocates one small extent per
> + * old extent and stays as fragmented as it was.
> + *
> + * The mapping still ends before a preallocated extent, which the write must
> + * fill instead of allocating new space, and before a compressed or inline
> + * extent, for which btrfs_dio_iomap_begin() falls back to buffered IO.
> + *
> + * It also ends after fs_info->max_extent_size, the largest extent a buffered
> + * write allocates, and after dio_data->cow_len_limit once an allocation of
> + * this write came back shorter than its mapping. Free space is fragmented
> + * then, and a longer mapping would only cost extent map lookups and failed
> + * allocation attempts. Neither limit ends the mapping before the end of @em.

This comment is overly lengthy.

I think the first paragraph is enough.

If there are special cases to be considered, a short comment at the 
location would be more helpful.

> + */
> +static u64 btrfs_dio_cow_write_len(struct btrfs_inode *inode,
> +				   const struct btrfs_dio_data *dio_data,
> +				   const struct extent_map *em, u64 start,
> +				   u64 len)
> +{
> +	u64 limit = inode->root->fs_info->max_extent_size;
> +	u64 cur = btrfs_extent_map_end(em);
> +	u64 end;
> +
> +	if (dio_data->cow_len_limit)
> +		limit = min(limit, dio_data->cow_len_limit);
> +	end = min(start + len, max(cur, start + limit));
> +
> +	while (cur < end) {
> +		struct extent_map *next;
> +		bool stop;
> +
> +		next = btrfs_get_extent(inode, NULL, cur, end - cur);
> +		/* The next mapping will look up the extent map again. */
> +		if (IS_ERR(next))
> +			break;
> +		stop = (next->flags & EXTENT_FLAG_PREALLOC) ||
> +		       btrfs_extent_map_is_compressed(next) ||
> +		       next->disk_bytenr == EXTENT_MAP_INLINE;

I can understand that we want to skip PREALLOC, as that range *may* need 
NOCOW.

But I can not understand why we want to skip compressed.

E.g. we have the following file layout:

|C| = compressed
|/| = uncompressed

  0     4k     8K     12K
  |CCCCC|//////|CCCCCC|

Then doing a 12K dio write into one 12K extent seems completely valid.

Stop compression will not help at all, since dio will never be compressed.

Thanks,
Qu

> +		if (!stop)
> +			cur = btrfs_extent_map_end(next);
> +		btrfs_free_extent_map(next);
> +		if (stop)
> +			break;
> +		cond_resched();
> +	}
> +
> +	return min(cur, end) - start;
> +}
> +
>   static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>   		loff_t length, unsigned int flags, struct iomap *iomap,
>   		struct iomap *srcmap)
> @@ -386,6 +455,7 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>   	u64 len = length;
>   	const u64 data_alloc_len = length;
>   	u32 unlock_bits = EXTENT_LOCKED;
> +	u64 cow_len_limit;
>   
>   	/*
>   	 * We could potentially fault if we have a buffer > PAGE_SIZE, and if
> @@ -443,7 +513,9 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>   		}
>   	}
>   
> +	cow_len_limit = dio_data->cow_len_limit;
>   	memset(dio_data, 0, sizeof(*dio_data));
> +	dio_data->cow_len_limit = cow_len_limit;
>   
>   	/*
>   	 * We always try to allocate data space and must do it before locking
> @@ -512,7 +584,20 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>   		goto unlock_err;
>   	}
>   
> -	len = min(len, em->len - (start - em->start));
> +	/*
> +	 * Reads and NOCOW writes (into a preallocated extent or an extent of a
> +	 * NODATACOW inode) use the existing extent and must stay within it. A
> +	 * COW write gets a new extent and can go past it. It needs the data
> +	 * space reserved above: without it (a NOWAIT write, or no space left)
> +	 * only a NOCOW write can succeed, see btrfs_get_blocks_direct_write().
> +	 */
> +	if (dio_data->data_space_reserved &&
> +	    !(em->flags & EXTENT_FLAG_PREALLOC) &&
> +	    !(BTRFS_I(inode)->flags & BTRFS_INODE_NODATACOW))
> +		len = btrfs_dio_cow_write_len(BTRFS_I(inode), dio_data, em,
> +					      start, len);
> +	else
> +		len = min(len, em->len - (start - em->start));
>   
>   	/*
>   	 * If we have a NOWAIT request and the range contains multiple extents
> 
> ---
> base-commit: c1cd84c09d572ac1c202d1b196c48bc7b1b5ca9f
> change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

