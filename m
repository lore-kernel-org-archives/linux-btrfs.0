Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278449;
	b=YWz4Mxd5Xtn2eYY52B6HQ4YvecC0zeMHEfk3g2bgAdgPuMNe0VpLCtl9uu/9EqfzJv+b
	 HbLS+mjIjiqyHAWPJNqfMHbCIijlcNBvB/uh8taEex/A+jPhK2/DF9p6PrCPekdYLdqzL
	 dVVm823v2r3YptVkDQilcptN+primbfFff+RDZiThC3YxICuqElu8xZ1YfE7qkQayQ4rI
	 rr+Pu8id4EvRU6NCwDpPe3Siv7jc6qZA+eE+1fK8d4pMGme/CxIzvHH3lx3r0JqVLnvUy
	 BfJ9gidyT3eQ2oKJi/qSh03wX3RFlDbl3AyLa25yy6rMp26jDp6kKFyOz8rw8V3oVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XUFk/PW6JVGODPYPbZKtYwgH+CCC238G8iYyQoUGQMs=;
	b=GYUu8Rgbzmt2e7vZdWJdxa6InvXsyYsHVjKo4EOdEQYB2ZSTCzDfxyKjDqNGGV7++ei2
	 EMRwK10k1TXIwA6rsO0Bz3MLVwul9GPuaoJVxqwF8WkZGz2nX7Mxft/f7rnFIsgA76S+x
	 2nHLnV4sVcqLnxCU9WFVPMPzr0WpJm0JL6Takn/so/voW+hNiyOYTElsWu3iYURZ9Rc84
	 Afo6YCllYKFqKCUsKk9bpsi7d1uOZdZdnwEug0QWBkOS9I3Gtvedg5ZD6OhWlJ/LYjJcn
	 BVo1R6lJ900WI08ExWQMNzSK4WULLoJXA8eae0TvGAndVisM95kmIksYxDnaRQ7h/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OmhNpEwy;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448F0606A321
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 20:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448F0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OmhNpEwy
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so4206119a12.3
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 12:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797278448; x=1797883248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XUFk/PW6JVGODPYPbZKtYwgH+CCC238G8iYyQoUGQMs=;
        b=OmhNpEwyUfg7Qt6969nZ0dHddKEPk5QgQa7HePjflTHO3fzptGyg5OS0KfOQHPy9Nv
         9caEVVO+fKtiLl/AL8OjeGRku5kTHZUenRIoq+jcwv4fr1/59ke8b3AY/L5QYTD+Zzsg
         11a9bqa95gKF1Kn7F+9CznJt9dkLV4oyoTwnhMJZAnuVX/vDS7dwa4iKp0Kfzpq2NUYN
         C/sV9vpstcqIVd/snNSTyRBwHskRgO9yTt3xgzBm95Du36a8cgjNy4q2oadLZtghoIJB
         HShyHZrs5RTdKUsLlveeON3+6JNNfeWCbKwJruUgKhYmD76M8xyt5QOe6p+nYr2IRbZZ
         wCcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278448; x=1797883248;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XUFk/PW6JVGODPYPbZKtYwgH+CCC238G8iYyQoUGQMs=;
        b=v1mhIrC0UHX0GOhW00OCMdnDyRVP9nlakgAcKpXBvRDLBKn/0csfOEvBxwQnOKmvmL
         sLSytOWtJlAKls6EYoltw5AztR8HO+Hs/TeP2zutZ/H/M4ee2N93SQlzI5JGn3qpMaMj
         G9D8BqqlUUtv4SINxN1NlKcC8SDoxHFWa/uB2JarskeRg0ylkKFt0mOnzhOG6qxpfDmK
         30hYQuaz3Ap4o04g0F9u8OoAPt5FeImg2xrROEBIj23S9QxXxRQ5nxn4bx18Crr+slwv
         bfSIgjhkZVRO+BUNTI1Nwr8Pt6nZMwhCgDhtvnGDeNBCGAhR85+ySoNyeFjHoHGK+TRg
         Irjg==
X-Forwarded-Encrypted: i=1; AL+hErG9egI+T1JHd/T0BvURwhDtTpTcx5/dqN5Bq4FUtlEdMCkcFYXktQnWU08CG5cG0edjectkSpyxfY8GMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdgD6WWjerh78bO1j+mK/bAqol2duBtTPqGNblwNs745nf3FVU
	PA5xtqYGDISNZOjdeg9Ck/1bhCkVK2oHXy970j4OS+I/TxuD1EacLFMW7j4HunpK+xs=
X-Gm-Gg: AZFdTZdc7P8tSmOKx1BAMikoWS0fqGqhC+yjJ1xB5o8SRPkqiBOenSnoin7eZ3XQB8C
	1OgfPk52AD79M5DJV8fzvpERGTKd3JxLNj37WDLamfJAJeODq+v9EWZE7wQ1Lom0r2/tMNmcm4+
	71jz7X76Ns7v9T8N10Xa8mz47a6V3niXYnqAN2869Wf3zXgFi89IMIAD8zALAOS8+ZapLeG41YL
	s7iTqCjyukspFXglS8nBlXqxWYtqnYxSn4juFg8m+SGSBrHo61v1qboVerFlnbEyVnWUZFKfSJE
	p4FkSdIiHhOuMBmCc61nsC+v6cEb6/eatDvbrj5DHNvQLET4QWrmJXdGn5IXiQZ3Xbh9i52T1H3
	gJqgq9DYpo/emt18MawJQCgEkGshiuabiaSf1BpNzSAoocUGLfc9H8KLO1rdoNDi8Aor5so0hx7
	x60YhJzvGzuu9MAl8A9rlAHZhXVF+h26M+spxgi0y3HLLTHfuITse3LCWCqLNydnlsUgNocZ0Jg
	zklTZ9Y/MaY+DRNVa2nhi13SG2YRvB5s5qRjXTaIZs2yT4c+43lkZLwLevDPNIoz6lsZ3G4dNHq
	joHzjzpihIVKvuK34BRrFzU=
X-Received: by 2002:a05:6402:e81:b0:6c6:2dec:7017 with SMTP id 4fb4d7f45d1cf-6c62dec764cmr2191877a12.14.1797278447469;
        Mon, 14 Dec 2026 12:00:47 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba964sm51780885ad.75.2026.12.14.12.00.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:00:46 -0800 (PST)
Message-ID: <ddc70a21-8be1-4905-bd46-4f502031d416@suse.com>
Date: Tue, 15 Dec 2026 06:30:42 +1030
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
Subject: Re: [PATCH] btrfs: clear eb writeback flag before writeback tag in
 the buffer_tree
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <f72d442b1dbd12dbeed6ec51873b1fbe6b77e201.1797276428.git.fdmanana@suse.com>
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
In-Reply-To: <f72d442b1dbd12dbeed6ec51873b1fbe6b77e201.1797276428.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/15 05:58, fdmanana@kernel.org 写道:
> From: Filipe Manana <fdmanana@suse.com>
> 
> We have the following race:
> 
>    Task A (fs_info->endio_meta_workers)       Task B (close_ctree)
>    ---------------------------                --------------------
>    end_bbio_meta_write()
>      for each folio in eb:
>        btrfs_meta_folio_clear_writeback()
>      buffer_tree_clear_mark(eb,
>        PAGECACHE_TAG_WRITEBACK)
>                                               btrfs_commit_super()
>                                                 btrfs_commit_transaction()
>                                                   btrfs_btree_wait_writeback_range()
>                                                     -> PAGECACHE_TAG_WRITEBACK is
>                                                        clear, misses eb
>                                               invalidate_and_check_btree_folios()
>                                                 invalidate_inode_pages2()
>                                                   folio_wait_writeback() -> no-op
>                                                   try_release_extent_buffer()
>                                                     -> EXTENT_BUFFER_WRITEBACK is
>                                                        still set, returns 0 (-EBUSY)
>                                                 xa_for_each(&fs_info->buffer_tree)
>                                                   -> extent_buffer_under_io(eb) is
>                                                      true -> btrfs_warn() and
>                                                      WARN_ON_ONCE()
>      clear_and_wake_up_bit(
>        EXTENT_BUFFER_WRITEBACK, &eb->bflags)
> 
> Fix this by chaning end_bbio_meta_write() to clear EXTENT_BUFFER_WRITEBACK
> from the eb right before clearing PAGECACHE_TAG_WRITEBACK from buffer_tree
> and do both operations while holding the fs_info->buffer_tree lock.
> 
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261213062324.3679300-1-cucdylandeng@gmail.com/
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu
> ---
>   fs/btrfs/extent_io.c | 24 +++++++++++++++++++++++-
>   1 file changed, 23 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index 47b7d80b880e..143343abef80 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -2389,6 +2389,9 @@ static struct extent_buffer *find_extent_buffer_nolock(
>   static void end_bbio_meta_write(struct btrfs_bio *bbio)
>   {
>   	struct extent_buffer *eb = bbio->private;
> +	struct btrfs_fs_info *fs_info = eb->fs_info;
> +	XA_STATE(xas, &fs_info->buffer_tree, eb->start >> fs_info->nodesize_bits);
> +	unsigned long flags;
>   
>   	if (bbio->bio.bi_status != BLK_STS_OK)
>   		set_btree_ioerr(eb);
> @@ -2401,8 +2404,27 @@ static void end_bbio_meta_write(struct btrfs_bio *bbio)
>   	for (int i = 0; i < num_extent_folios(eb); i++)
>   		btrfs_meta_folio_clear_writeback(eb->folios[i], eb);
>   
> -	buffer_tree_clear_mark(eb, PAGECACHE_TAG_WRITEBACK);
> +	/*
> +	 * Clear EXTENT_BUFFER_WRITEBACK before PAGECACHE_TAG_WRITEBACK while
> +	 * holding the buffer_tree lock:
> +	 *
> +	 * 1) btrfs_btree_wait_writeback_range() scans buffer_tree by
> +	 *    PAGECACHE_TAG_WRITEBACK under RCU. Clearing the flag (with the
> +	 *    barrier in clear_and_wake_up_bit()) before clearing the xarray
> +	 *    mark ensures a waiter that misses @eb in buffer_tree always sees
> +	 *    EXTENT_BUFFER_WRITEBACK already cleared.
> +	 *
> +	 * 2) Holding the xarray lock prevents release_extent_buffer() from
> +	 *    erasing and freeing @eb and prevents lock_extent_buffer_for_io()
> +	 *    from setting PAGECACHE_TAG_WRITEBACK for a new writeback before we
> +	 *    clear the old mark.
> +	 */
> +	xas_lock_irqsave(&xas, flags);
> +	xas_load(&xas);
>   	clear_and_wake_up_bit(EXTENT_BUFFER_WRITEBACK, &eb->bflags);
> +	xas_clear_mark(&xas, PAGECACHE_TAG_WRITEBACK);
> +	xas_unlock_irqrestore(&xas, flags);
> +
>   	bio_put(&bbio->bio);
>   }
>   

