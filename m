Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141250;
	b=hDTu1XYCwx+b+tGe9J4y8JVZxPWHb5S54OK/TgStKEmUd0jaKdumFEiNw6oGHErU68L/
	 EVcxwhRBPY9e+tT/U6WC6baAulDJRKwaGRhMZLWisHARH75ziU5/5N72flD00YCQ9vsOb
	 QSIqmVioojnkW2b5/IETATbrx/XjmHSxuocG4jt2cYpjObUqwm7JXwJF6w6QV9iaWYJfs
	 SS6G7unBoRoNajt64ZyhwtD5ifnMiuRCz4Rqcl9W/D6kw5sThmCc73xGszEX7Bjbao22/
	 6w2mJff/vanvpHaIRNtEIV4wCoyn7K9mm1SKTqQuKl4PPRC3lg8XnXHLdYOc3nHvN9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141250;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:User-Agent:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=v9QL8Ym8vKlxCOPBDs0Ek7wPIsAAPZIhAiL5CWIIIyc=;
	b=uSZJ5jriqBXOCzBQHx0wUIZkIx5dZbX2aUkItnHqJEE2LRvzFVqxCbt3UgcpyezL1796
	 YC6ED/bHGDYT7itLbTmBnZU/6uB2jVyOSsdNBxGx7DvqbC9k/UZZQ3cG1r+y19qq5PiFq
	 7s0k0/6MHnarSzOq71P3XjpFuDp3/lA7Iq5wmT+A6QzmfuykXuptQn47frRIyHqhNvjSW
	 bjA8AMYlOU7nEX2K+eBIa5ObY/YM3cW8lfrfSXhH4zQc6l3/3Td82SchxI6wVltA7ar1x
	 ISlHY16h6oLSg4IxlTXvIDLR2DTWtbKvZCBw2p5ulpFVeRJVGqwvYvH6HIynRBElvRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="r6S/F+yH";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/4lh5nxG";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="r6S/F+yH";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="/4lh5nxG";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7C6606A325
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 16:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=r6S/F+yH;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/4lh5nxG;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=r6S/F+yH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/4lh5nxG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6CD9222295;
	Tue,  1 Dec 2026 16:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796141248;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v9QL8Ym8vKlxCOPBDs0Ek7wPIsAAPZIhAiL5CWIIIyc=;
	b=r6S/F+yH30FK1VlNpNK0Q1nzw84X5IOpRmV40qfCOBwFjltC51LV/2E7SafMsJ07dN4Zdn
	DfdmeJZk+sfwF3zE6kkSAOi+1VqZP/RQwhQkouc4HwIgvaatOZjNwornOxGFLpcvHenIIv
	sgMqQm/RcJarS6k7bTpUeaCW3tDzPkU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796141248;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v9QL8Ym8vKlxCOPBDs0Ek7wPIsAAPZIhAiL5CWIIIyc=;
	b=/4lh5nxG2wNtbgrphPXB1dbUrw8N5HbRPupV6gJQH74yC1DfBLLDxd8kJ/kK6Tzje3MOWn
	tictwgumJsUvSUAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796141248;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v9QL8Ym8vKlxCOPBDs0Ek7wPIsAAPZIhAiL5CWIIIyc=;
	b=r6S/F+yH30FK1VlNpNK0Q1nzw84X5IOpRmV40qfCOBwFjltC51LV/2E7SafMsJ07dN4Zdn
	DfdmeJZk+sfwF3zE6kkSAOi+1VqZP/RQwhQkouc4HwIgvaatOZjNwornOxGFLpcvHenIIv
	sgMqQm/RcJarS6k7bTpUeaCW3tDzPkU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796141248;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v9QL8Ym8vKlxCOPBDs0Ek7wPIsAAPZIhAiL5CWIIIyc=;
	b=/4lh5nxG2wNtbgrphPXB1dbUrw8N5HbRPupV6gJQH74yC1DfBLLDxd8kJ/kK6Tzje3MOWn
	tictwgumJsUvSUAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 30EBA134E9;
	Tue,  1 Dec 2026 16:07:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3QrSA8DwDmtIZQAAD6G6ig
	(envelope-from <dsterba@suse.cz>); Tue, 01 Dec 2026 16:07:28 +0000
Date: Tue, 1 Dec 2026 17:07:26 +0100
From: David Sterba <dsterba@suse.cz>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>, Boris Burkov <boris@bur.io>,
	Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>,
	Josef Bacik <josef@toxicpanda.com>, Christoph Hellwig <hch@lst.de>,
	Hans Holmberg <Hans.Holmberg@wdc.com>,
	Wilfred Mallawa <wilfred.opensource@gmail.com>,
	Qu Wenruo <wqu@suse.com>
Subject: Re: [PATCH v2 2/5] btrfs: zoned: save last allocation as placement
 hint
Message-ID: <20261201160726.GA19892@twin.jikos.cz>
Reply-To: dsterba@suse.cz
References: <20261127150601.803290-1-johannes.thumshirn@wdc.com>
 <20261127150601.803290-3-johannes.thumshirn@wdc.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127150601.803290-3-johannes.thumshirn@wdc.com>
User-Agent: Mutt/1.5.23.1-rc1 (2014-03-12)
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	HAS_REPLYTO(0.30)[dsterba@suse.cz];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,kernel.org,wdc.com,bur.io,suse.com,toxicpanda.com,lst.de,gmail.com];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	REPLYTO_ADDR_EQ_FROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.50

On Fri, Nov 27, 2026 at 04:05:58PM +0100, Johannes Thumshirn wrote:
> Save the last allocation of a data extent in the inode and if set use it
> as a placement hint for a subsequent extent allocation in the extent
> allocator.
> 
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>  fs/btrfs/btrfs_inode.h  | 2 ++
>  fs/btrfs/inode.c        | 5 +++++
>  fs/btrfs/ordered-data.c | 7 +++++--
>  3 files changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
> index ec1b57d95af4..c9893a1e433b 100644
> --- a/fs/btrfs/btrfs_inode.h
> +++ b/fs/btrfs/btrfs_inode.h
> @@ -342,6 +342,8 @@ struct btrfs_inode {
>  	struct rw_semaphore i_mmap_lock;
>  
>  	struct inode vfs_inode;
> +
> +	u64 last_alloc;

This increases size of inode, is wrongly placed after the embedded VFS
inode.  Have you checked if the size grows? It seems to be used only in
zoned mode, so it could be behind an ifdef or potentially merged with
another inode item.

If this is meant only for zoned mode the name could reflect it too.
