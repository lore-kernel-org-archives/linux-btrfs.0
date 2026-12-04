Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378757;
	b=B+c2zX1B85UCvD6T0CExPhWb2DkSaXlidi/MbJdIyM/5Hi3ZyIhve/POs18+TYIQT01f
	 yH0Q18EBFX8GDmBzeCWvsgcXoNzIEbyWSHbEyZjvw3j3kTveGfKkTmFwlHaCevHrPTRYR
	 y70nJEFublps2RVvhzFEx9yNmKf0q2cK7+Udt6UUb2qjxoUM7ujsx4oq+lWuGmiNUCG4U
	 rQHY0flj19nKU+ilB9Ge2Lu8WLv9lPpNf5qYCwZs9POF24STxs/nfcjHjQIEFvdmz9Ck1
	 V367Z+3doEbMYQMLHEeGGxgJiZmgJv+cVnRthkwVvmkqOJKetL2KfAhZTJXMAgd1eZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378757;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=C+HD+y4VlIN4qej9BJle5tWkha1JzgQs41bTxWMNzS0tLtpnNCdElWsDlybtNZ6wLWLF
	 M5tLh15LfQTmH2B72x1O67iMwXPqvRSN19eeqI19YdA3oY+10YnVpkfCPaNZmquKRiznB
	 yWnPMpQU+r3Ho2LKhsqjLTGwdy3EJDvKm7qrMdO7zmkNDiPCOoi+3IGaKsrtmPbRbguRw
	 KTM8pcLeQAP4S2PpXEJCxC0sRnBmygrRtQPMwIXIekVMD4gjKzndyun2r5JrYwjTXbkLI
	 FIasTTldAvGJF+kAuVhSAOdIDI0N8Yt+l/ZqskicP2oli4BAs8aIyZ16n25LFf36Xwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vo8iHm8j;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vo8iHm8j;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B8B606A322;
	Fri,  4 Dec 2026 10:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vo8iHm8j;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vo8iHm8j
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6FBE05D2E9;
	Fri,  4 Dec 2026 10:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796378752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=TjIWbyAmibe+kytT8g0jp7dssaCGt8UlwqnthcGy+nHtHaqMYLKBix/7MZD0J9EukLSwep
	COQ35RTdEwh80CBKyzLFK26xmQbYyuKfeDJFdB4qZUtxbNnwvE7ohlQN03kX2iglw9jDkN
	ivSpLMJHxWcJ903fWYRvlvXFyiNEgnQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796378752;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=Vo8iHm8jXDxFTI36jI8gPkJu7mdOwvfbEfmWaHhgXQti1LlJmG69XWP1pNWDXrTqEbwpZQ
	ie/KwiOUH335uzCg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Vo8iHm8j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796378752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=TjIWbyAmibe+kytT8g0jp7dssaCGt8UlwqnthcGy+nHtHaqMYLKBix/7MZD0J9EukLSwep
	COQ35RTdEwh80CBKyzLFK26xmQbYyuKfeDJFdB4qZUtxbNnwvE7ohlQN03kX2iglw9jDkN
	ivSpLMJHxWcJ903fWYRvlvXFyiNEgnQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796378752;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=Vo8iHm8jXDxFTI36jI8gPkJu7mdOwvfbEfmWaHhgXQti1LlJmG69XWP1pNWDXrTqEbwpZQ
	ie/KwiOUH335uzCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DAB741352B;
	Fri,  4 Dec 2026 10:05:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rO2DKH6QEmsZOwAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Fri, 04 Dec 2026 10:05:50 +0000
Date: Fri, 4 Dec 2026 10:05:49 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Qu Wenruo <wqu@suse.com>
Cc: Brahmajit Das <listout@listout.xyz>, dsterba@suse.com, 
	linux-btrfs@vger.kernel.org, clm@fb.com, mason@kernel.org, david@kernel.org, jgg@ziepe.ca, 
	jhubbard@nvidia.com, peterx@redhat.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, Brahmajit Das <bdas@suse.de>, 
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, willy@infradead.org, jack@suse.cz, hch@lst.de
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
Message-ID: <axKGJtCg4ZrHlqqA@pedro-suse.tail5790ac.ts.net>
References: <20261202041853.4184717-1-listout@listout.xyz>
 <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
 <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
X-Rspamd-Queue-Id: 6FBE05D2E9
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[18];
	TAGGED_RCPT(0.00)[d6f123d4060990f0f3ff];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

+CC willy, jack, hch

On Fri, Dec 04, 2026 at 07:13:08AM +1030, Qu Wenruo wrote:
> 
> 
> 在 2026/12/3 23:58, Pedro Falcato 写道:
> [...]
> > > When the read completes, the folio is re-dirtied without notifying the
> > > fs:
> > > 
> > >    bio_release_pages()
> > >      folio_mark_dirty()
> > >        btrfs_data_dirty_folio()
> > >          filemap_dirty_folio()
> > 
> > FWIW, this sounds like a variant of
> > https://lore.kernel.org/linux-mm/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/.
> > (which I will respin soon)
> 
> One assumption doesn't meet the current code.
> 
> >  - ->dirty_folio() relies on buffers/IFS/etc being attached to the
> >   folios. It _cannot_ attach them itself, as dirty_folio() cannot
> >   block.
> 
> Iomap is already attaching it:
> 
> iomap_dirty_folio()
>   ifs_alloc(inode, folio, 0);
>     gfp = GFP_NOFS | __GFP_NOFAIL;
>     ifs = kzalloc_flex(..., gfp);
> 
> Either it's already a bug, or we won't hit such folio without private for
> the non-sleeping routes.

This is, strictly speaking, a bug. Per Documentation/filesystems/locking.rst:

locking rules:
	All except dirty_folio and free_folio may block

I think currently, de facto, it's not very likely to be hit[1]. Mostly because,
for writenotify filesystems/VMAs, you'll always trip over ->page_mkwrite()
(marking the folio dirty), and cleaning will always write-protect it before
clearing the dirty flag off the folio.

[1] I _think_ there are ways to hit it, if you go down funky folio_cancel_dirty()
paths.

> 
> > 
> > > 
> > > If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
> > > touch any btrfs state, and the next writeback calls folio_invalidate()
> > > on a folio without private, triggering the above ASSERT() in the
> > 
> > ? why is writeback calling folio_invalidate()?
> 
> If a folio is beyond EOF, we have no need to write it, thus can go
> invalidating it directly.

Why would you not rely on truncation itself to invalidate it?

> 
> Or is there any better solution from the perspective of MM?

My understanding is that the truncation logic should correctly handle
the semantics you want. 

As for the GUP problem, yes, this is yet another issue. It is known.
->dirty_folio() implementations cannot assume the memory allocation will
succeed. And there's no possible fallback to "failure to dirty a folio".

The real solution (in my series) is to simply not discard this at-will.
invalidate_folio() seems to be yet another variant of this issue.

For what it's worth, I observed a similar issue in mm/truncate code. I don't
know what the correct approach would be. Keep the private around for GUP pins?
Reject the truncate altogether?

(I don't think it's possible to do this last option; keeping the private is
also weird, and I don't see how you can possibly ditch it after the folio is
orphaned)

-- 
Pedro
